using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Diagnostics;
using Ordering.API.Data;
using Ordering.API.Services;

var builder = WebApplication.CreateBuilder(args);

// Register controllers and OpenAPI.
builder.Services.AddControllers();
builder.Services.AddOpenApi();

// Register the Ordering database.
builder.Services.AddDbContext<OrderContext>(options =>
{
    options.UseSqlite(
        builder.Configuration.GetConnectionString("OrderingConnection"));
    options.ConfigureWarnings(w =>
        w.Ignore(RelationalEventId.PendingModelChangesWarning));
});

// Register an HTTP client for Basket.API.
var basketHttpClient = builder.Services.AddHttpClient("Basket", client =>
{
    client.BaseAddress = new Uri(
        builder.Configuration["Services:Basket"]!);
});

if (builder.Environment.IsDevelopment())
{
    basketHttpClient.ConfigurePrimaryHttpMessageHandler(() => new HttpClientHandler
    {
        ServerCertificateCustomValidationCallback =
            HttpClientHandler.DangerousAcceptAnyServerCertificateValidator
    });
}

// Register application services.
builder.Services.AddScoped<BasketService>();

var app = builder.Build();

using (var scope = app.Services.CreateScope())
{
    var db = scope.ServiceProvider.GetRequiredService<OrderContext>();
    await db.Database.MigrateAsync();

    (string Name, string Definition)[] columns =
    [
        ("Discount", "TEXT NOT NULL DEFAULT '0'"),
        ("PaymentIntentId", "TEXT NULL"),
        ("PaymentSummary_Last4", "TEXT NOT NULL DEFAULT ''"),
        ("PaymentSummary_Brand", "TEXT NOT NULL DEFAULT ''"),
        ("PaymentSummary_ExpMonth", "INTEGER NOT NULL DEFAULT 0"),
        ("PaymentSummary_ExpYear", "INTEGER NOT NULL DEFAULT 0"),
        ("ReturnReason", "TEXT NULL"),
        ("ReturnComments", "TEXT NULL"),
        ("ReturnedAt", "TEXT NULL")
    ];

    await EnsureColumnsExistAsync(db, "Orders", columns);
}

// Configure the HTTP request pipeline.
if (app.Environment.IsDevelopment())
{
    app.MapOpenApi();
    app.UseHttpsRedirection();
}

app.MapControllers();

app.Run();

static async Task EnsureColumnsExistAsync(
    DbContext db,
    string tableName,
    (string Name, string Definition)[] columns)
{
    var connection = db.Database.GetDbConnection();
    var shouldClose = connection.State != System.Data.ConnectionState.Open;
    if (shouldClose)
    {
        await connection.OpenAsync();
    }

    try
    {
        var existingColumns = new HashSet<string>(StringComparer.OrdinalIgnoreCase);
        await using (var checkCmd = connection.CreateCommand())
        {
            checkCmd.CommandText = $"PRAGMA table_info(\"{tableName}\");";
            await using var reader = await checkCmd.ExecuteReaderAsync();
            var nameOrdinal = reader.GetOrdinal("name");
            while (await reader.ReadAsync())
            {
                existingColumns.Add(reader.GetString(nameOrdinal));
            }
        }

        foreach (var (name, definition) in columns)
        {
            if (existingColumns.Contains(name))
            {
                continue;
            }

            await using var alterCmd = connection.CreateCommand();
            alterCmd.CommandText =
                $"ALTER TABLE \"{tableName}\" ADD COLUMN \"{name}\" {definition};";
            await alterCmd.ExecuteNonQueryAsync();
        }
    }
    finally
    {
        if (shouldClose)
        {
            await connection.CloseAsync();
        }
    }
}
