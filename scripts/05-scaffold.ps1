$ErrorActionPreference = 'Stop'
Set-Location C:\agents_team_ws\workspace
function Run { param([scriptblock]$c) & $c; if ($LASTEXITCODE) { throw "Failed: $c" } }

Run { dotnet new sln -n KinAikya --format sln }
Run { dotnet new classlib -n KinAikya.Domain         -o src/KinAikya.Domain         -f net10.0 }
Run { dotnet new classlib -n KinAikya.Application    -o src/KinAikya.Application    -f net10.0 }
Run { dotnet new classlib -n KinAikya.Infrastructure -o src/KinAikya.Infrastructure -f net10.0 }
Run { dotnet new webapi   -n KinAikya.Api            -o src/KinAikya.Api            -f net10.0 }
Run { dotnet new xunit    -n KinAikya.UnitTests        -o tests/KinAikya.UnitTests        -f net10.0 }
Run { dotnet new xunit    -n KinAikya.IntegrationTests -o tests/KinAikya.IntegrationTests -f net10.0 }

Run { dotnet add src/KinAikya.Application    reference src/KinAikya.Domain }
Run { dotnet add src/KinAikya.Infrastructure reference src/KinAikya.Application }
Run { dotnet add src/KinAikya.Api            reference src/KinAikya.Application src/KinAikya.Infrastructure }
Run { dotnet add tests/KinAikya.UnitTests        reference src/KinAikya.Application src/KinAikya.Domain }
Run { dotnet add tests/KinAikya.IntegrationTests reference src/KinAikya.Api }

Get-ChildItem -Recurse -Filter *.csproj | ForEach-Object { $p = $_.FullName; Run { dotnet sln KinAikya.sln add $p } }

# Remove template samples so the scaffold has no features
Remove-Item src\KinAikya.Domain\Class1.cs, src\KinAikya.Application\Class1.cs, src\KinAikya.Infrastructure\Class1.cs -ErrorAction SilentlyContinue
Remove-Item tests\KinAikya.UnitTests\UnitTest1.cs, tests\KinAikya.IntegrationTests\UnitTest1.cs -ErrorAction SilentlyContinue
Remove-Item src\KinAikya.Api\*.http -ErrorAction SilentlyContinue

# Minimal Program.cs (replaces the weather sample)
@'
var builder = WebApplication.CreateBuilder(args);
var app = builder.Build();
app.Run();

public partial class Program { }
'@ | Set-Content src\KinAikya.Api\Program.cs -Encoding utf8

Run { dotnet build KinAikya.sln }
Run { dotnet test  KinAikya.sln }
"OK"
