using Hellang.Middleware.ProblemDetails;
using Joblogic.AppStore.SmartFormDeploymentAPI.Configurations;
using Joblogic.AppStore.SmartFormDeploymentAPI.Middlewares;
using JobLogic.AppStore.SmartFormDeploymentAPI.Models;
using Microsoft.Extensions.Options;
using System.Text.Json.Serialization;

var builder = WebApplication.CreateBuilder(args);

builder.Services.Configure<AppSettings>(builder.Configuration);

Func<IServiceProvider, AppSettings> appConfigFunc =
    x => x.GetRequiredService<IOptionsMonitor<AppSettings>>().CurrentValue;

var env = builder.Environment;
var configuration = builder.Configuration;


// Add services to the container.
builder.Services.AddMemoryCache();

builder.Services.AddAppDbContext(appConfigFunc);

builder.Services.AddControllers().AddJsonOptions(options => {
    options.JsonSerializerOptions.PropertyNamingPolicy = null;
    options.JsonSerializerOptions.Converters.Add(new JsonStringEnumConverter());
});

builder.Services.AddEndpointsApiExplorer();

builder.Services.AddSwaggerDocumentation();

//builder.Services.AddCors(configuration, env);

builder.Services.ConfigureProblemDetails();

// builder.Services.AddAuth(configuration, env);

builder.Services.AddIdentityServerClient(configuration);

builder.Services.AddProxyClientFactory(env, appConfigFunc);

builder.Services.AddHttpClient();

builder.Services.AddHttpContextAccessor();

builder.Services.AddAppLifetimeLogging();

builder.Services.AddAppServices();

builder.Logging.AddConsole();      // Logs to console
builder.Logging.AddDebug();        // Logs to Debug window (useful for development)

var app = builder.Build();

// Configure the HTTP request pipeline.
if (app.Environment.IsDevelopment())
{
}

app.UseProblemDetails();

app.UseSwaggerDocumentation();

app.UseHttpsRedirection();

//app.UseCors(CorsConfig.CorsPolicy);

app.UseAppLifetimeLogging();

// app.UseAuthentication();

// app.UseAuthorization();

app.UseMiddleware<UserContextMiddleware>();

app.MapControllers();

app.Run();
