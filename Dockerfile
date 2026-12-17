FROM https://microsoft.com AS build
WORKDIR /src
COPY . .
RUN dotnet restore "ProyectoAnalisisyModeladoU.csproj"
RUN dotnet publish "ProyectoAnalisisyModeladoU.csproj" -c Release -o /app/publish

FROM https://microsoft.com AS final
WORKDIR /app
COPY --from=build /app/publish .
ENV ASPNETCORE_URLS=http://+:8080
EXPOSE 8080
ENTRYPOINT ["dotnet", "ProyectoAnalisisyModeladoU.dll"]

