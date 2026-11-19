FROM mcr.microsoft.com/dotnet/aspnet:10.0 AS base
WORKDIR /app
ENV ASPNETCORE_HTTP_PORTS=8080
EXPOSE 8080

FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src
COPY ["Practica20261118/Practica20261118.csproj", "Practica20261118/"]
RUN dotnet restore "Practica20261118/Practica20261118.csproj"
COPY . .
WORKDIR /src/Practica20261118
RUN dotnet publish "Practica20261118.csproj" --configuration Release --output /app/publish /p:UseAppHost=false

FROM base AS final
WORKDIR /app
COPY --from=build /app/publish .
ENTRYPOINT ["dotnet", "Practica20261118.dll"]
