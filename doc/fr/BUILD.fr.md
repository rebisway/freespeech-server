# Compiler les serveurs

Il faut le SDK .NET 10 et le dépôt `freespeech-common` à côté de celui-ci.

```bash
dotnet build FreeSpeech.Server.slnx
dotnet test FreeSpeech.Server.slnx
dotnet run --project freespeech.relay --no-launch-profile --urls http://localhost:5299
```

`scripts\package-server.ps1` fabrique les archives d’installation dans `out\<programme>\release`. L’installation sur une machine est décrite dans [INSTALL_RELAY.fr.md](INSTALL_RELAY.fr.md).
