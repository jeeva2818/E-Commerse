using Basket.API.Data;
using Basket.API.Services;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Diagnostics;

var builder = WebApplication.CreateBuilder(args);

builder.Services.AddControllers();

builder.Services.AddDbContext<BasketContext>(options =>
{
    var connectionString =
        builder.Configuration.GetConnectionString("DefaultConnection");

    options.UseSqlite(connectionString);
    options.ConfigureWarnings(w =>
        w.Ignore(RelationalEventId.PendingModelChangesWarning));
});

var catalogServiceUrl =
    builder.Configuration["CatalogServiceUrl"]
    ?? throw new InvalidOperationException(
        "CatalogServiceUrl is missing from configuration.");

var catalogHttpClient = builder.Services.AddHttpClient<CatalogService>(client =>
{
    client.BaseAddress = new Uri(
        $"{catalogServiceUrl.TrimEnd('/')}/");
});

if (builder.Environment.IsDevelopment())
{
    catalogHttpClient.ConfigurePrimaryHttpMessageHandler(() => new HttpClientHandler
    {
        ServerCertificateCustomValidationCallback =
            HttpClientHandler.DangerousAcceptAnyServerCertificateValidator
    });
}

builder.Services.AddScoped<DiscountService>();

builder.Services.AddOpenApi();

var app = builder.Build();

using (var scope = app.Services.CreateScope())
{
    var db = scope.ServiceProvider.GetRequiredService<BasketContext>();
    await db.Database.MigrateAsync();

    await EnsureColumnExistsAsync(db, "Baskets", "ClientSecret", "TEXT NULL");
    await EnsureColumnExistsAsync(db, "Baskets", "PaymentIntentId", "TEXT NULL");
}

if (app.Environment.IsDevelopment())
{
    app.MapOpenApi();
    app.UseHttpsRedirection();
}

app.UseAuthorization();
app.MapControllers();

app.Run();

static async Task EnsureColumnExistsAsync(
    DbContext db,
    string tableName,
    string columnName,
    string columnDefinition)
{
    var connection = db.Database.GetDbConnection();
    var shouldClose = connection.State != System.Data.ConnectionState.Open;
    if (shouldClose)
    {
        await connection.OpenAsync();
    }

    try
    {
        await using var checkCmd = connection.CreateCommand();
        checkCmd.CommandText = $"PRAGMA table_info(\"{tableName}\");";

        var exists = false;
        await using (var reader = await checkCmd.ExecuteReaderAsync())
        {
            var nameOrdinal = reader.GetOrdinal("name");
            while (await reader.ReadAsync())
            {
                if (string.Equals(
                    reader.GetString(nameOrdinal),
                    columnName,
                    StringComparison.OrdinalIgnoreCase))
                {
                    exists = true;
                    break;
                }
            }
        }

        if (!exists)
        {
            await using var alterCmd = connection.CreateCommand();
            alterCmd.CommandText =
                $"ALTER TABLE \"{tableName}\" ADD COLUMN \"{columnName}\" {columnDefinition};";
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
