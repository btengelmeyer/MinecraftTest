using System.Diagnostics;

namespace WebApi.Services;
public class ProcessService
{
    public void RunPowershell(string scriptPath, params string[] args)
    {
        var psi = new ProcessStartInfo
        {
            FileName = "powershell",
            UseShellExecute = false,
            CreateNoWindow = true
        };
        psi.ArgumentList.Add("-ExecutionPolicy");
        psi.ArgumentList.Add("Bypass");
        psi.ArgumentList.Add("-File");
        psi.ArgumentList.Add(scriptPath);
        foreach (var a in args) psi.ArgumentList.Add(a);
        Process.Start(psi);
    }
}


