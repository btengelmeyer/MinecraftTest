using CoreRCON;
using System.Net;

namespace WebApi.Services;
public class RconService
{
    public async Task<string> SendAsync(string host, int port, string password, string cmd, int timeoutMs = 3000)
    {
        using var rcon = new RCON(IPAddress.Parse(host), (ushort)port, password);
        using var cts = new CancellationTokenSource(timeoutMs);
        await rcon.ConnectAsync(cts.Token);
        var resp = await rcon.SendCommandAsync(cmd, cts.Token);
        return resp ?? "";
    }
}


