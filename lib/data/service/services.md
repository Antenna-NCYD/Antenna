Services are in the lowest layer of your application. They wrap API endpoints and expose asynchronous response objects, such as Future and Stream objects. They're only used to isolate data-loading, and they hold no state. Your app should have one service class per data source. Examples of endpoints that services might wrap include:

- The underlying platform, like iOS and Android APIs
- REST endpoints
- Local files


Low level services are used to make network requests par exemple.