using System.Diagnostics.CodeAnalysis;
using System.Reflection;

// NUnit discovers fixtures using the game references copied by MSBuild.
[SuppressMessage("ReSharper", "CheckNamespace",
    Justification = "NUnit requires the global namespace for a setup fixture that covers the entire test assembly.")]
[SetUpFixture]
public class RimWorldResolverSetup
{
    [OneTimeSetUp]
    public static void RegisterRimWorldResolver()
    {
        var rimWorldDir = Environment.GetEnvironmentVariable("RimWorldDir") ??
                          Environment.GetEnvironmentVariable("RIMWORLD_DIR");
        if (string.IsNullOrEmpty(rimWorldDir))
            return;

        AppDomain.CurrentDomain.AssemblyResolve += (_, args) =>
        {
            var name = new AssemblyName(args.Name).Name;
            if (name is not ("Assembly-CSharp" or "UnityStubs" or "Waylith"))
                return null;

            var path = Path.Combine(rimWorldDir, $"{name}.dll");
            return File.Exists(path) ? Assembly.LoadFrom(path) : null;
        };
    }
}
