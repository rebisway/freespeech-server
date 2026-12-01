# Building the servers

You need the .NET 10 SDK and the `freespeech-common` repository next to this one.

```bash
dotnet build FreeSpeech.Server.slnx
dotnet test FreeSpeech.Server.slnx
dotnet run --project freespeech.relay --no-launch-profile --urls http://localhost:5299
```

`scripts\package-server.ps1` builds the installation archives in `out\<program>\release`. Installing on a machine is described in [INSTALL_RELAY.en.md](INSTALL_RELAY.en.md).
