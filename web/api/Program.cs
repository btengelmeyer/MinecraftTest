using Microsoft.AspNetCore.Mvc;
using WebApi.Services;

var builder = WebApplication.CreateBuilder(args);
builder.Services.AddSingleton<RconService>();
builder.Services.AddSingleton<ProcessService>();
var app = builder.Build();

var cfg = app.Configuration.GetSection("Servers");

app.MapGet("/api/status", () => Results.Ok(new {
    Java = new { Port = 25565, Rcon = 25575 },
    Bedrock = new { Port = 19132, Rcon = 19134 }
}));

app.MapPost("/api/server/{which}/start", ([FromRoute] string which, ProcessService ps) =>
{
    var section = cfg.GetSection(which.Equals("java", StringComparison.OrdinalIgnoreCase) ? "Java" : "Bedrock");
    var script = section.GetValue<string>("StartScript")!;
    ps.RunPowershell(Path.GetFullPath(Path.Combine(AppContext.BaseDirectory, script)));
    return Results.Ok();
});

app.MapPost("/api/server/{which}/stop", ([FromRoute] string which, ProcessService ps) =>
{
    var section = cfg.GetSection(which.Equals("java", StringComparison.OrdinalIgnoreCase) ? "Java" : "Bedrock");
    var script = section.GetValue<string>("StopScript")!;
    if (which.Equals("java", StringComparison.OrdinalIgnoreCase))
    {
        var pw = section.GetValue<string>("RconPassword")!;
        ps.RunPowershell(Path.GetFullPath(Path.Combine(AppContext.BaseDirectory, script)), "-RconPassword", pw);
    }
    else
    {
        ps.RunPowershell(Path.GetFullPath(Path.Combine(AppContext.BaseDirectory, script)));
    }
    return Results.Ok();
});

app.MapPost("/api/command/{which}", async ([FromRoute] string which, [FromBody] CommandDto body, RconService rcon) =>
{
    var section = app.Configuration.GetSection("Servers")
        .GetSection(which.Equals("java", StringComparison.OrdinalIgnoreCase) ? "Java" : "Bedrock");
    var host = section.GetValue<string>("RconHost")!;
    var port = section.GetValue<int>("RconPort");
    var pw   = section.GetValue<string>("RconPassword")!;
    var resp = await rcon.SendAsync(host, port, pw, body.Command);
    return Results.Ok(new { response = resp });
});

app.MapPost("/api/backup/now", (ProcessService ps) => {
    var script = Path.GetFullPath(Path.Combine(AppContext.BaseDirectory, "..", "..", "scripts", "backup.ps1"));
    ps.RunPowershell(script, "-KeepDays", "7");
    return Results.Accepted();
});

app.Run();

record CommandDto(string Command);


