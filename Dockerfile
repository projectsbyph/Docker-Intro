# Kopiera exekverbara filer in i vår image
# Köra vår exekverbara fil i containern

#Stage 1: Bygg applikationen
FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build

WORKDIR /src

# Kopiera projektfilen och installera beroenden
COPY *.csproj ./
RUN dotnet restore

# Kopiera resten av koden och bygg applikationen
COPY . ./
RUN dotnet publish -c Release -o /app/publish

#Stage 2: Skapa runtime image
FROM mcr.microsoft.com/dotnet/sdk:10.0 AS final
WORKDIR /app
COPY --from=build /app/publish .

ENTRYPOINT ["dotnet", "Docker-Intro.dll"]


