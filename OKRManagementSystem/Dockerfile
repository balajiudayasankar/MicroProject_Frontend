# Build stage
FROM mcr.microsoft.com/dotnet/sdk:9.0 AS build
WORKDIR /src

# Copy the project file and restore dependencies
COPY OKRManagementSystem.csproj ./
RUN dotnet restore

# Copy the entire source code
COPY . ./
RUN dotnet publish -c Release -o /app/publish

# Runtime stage
FROM mcr.microsoft.com/dotnet/aspnet:9.0 AS runtime
WORKDIR /app

# Copy published output from build stage
COPY --from=build /app/publish .

# Expose port (you can change this if needed)
EXPOSE 5111

# Set environment variable for ASP.NET Core to listen on port
ENV ASPNETCORE_URLS=http://+:5111

# Run the application
ENTRYPOINT ["dotnet", "OKRManagementSystem.dll"]
