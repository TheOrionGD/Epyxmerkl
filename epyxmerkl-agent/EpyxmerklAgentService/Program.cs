using Microsoft.Extensions.DependencyInjection;
using Microsoft.Extensions.Hosting;

namespace EpyxmerklAgentService
{
    internal class Program
    {
        private static void Main(string[] args)
        {
            Host.CreateDefaultBuilder(args)
                .UseWindowsService(options =>
                {
                    // The service name must match what's registered in the SCM
                    options.ServiceName = "EpyxmerklAgentService";
                })
                .ConfigureServices(services =>
                {
                    services.AddHostedService<AgentService>();
                })
                .Build()
                .Run();
        }
    }
}


