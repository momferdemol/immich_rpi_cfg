<pre>
  Title: Immich photo server
  Author: Momfer de Mol
  Status: Active
  Created: 07-06-2026
</pre>

# Immich

# Folder structure

- [Docker Compose](.docker/docker-compose.yml)
- [Installation Steps](./docs/installation.md)

# Immich CLI

Authenticate

```sh
immich login http://192.168.10.25:2283/api [API-KEY]
```

Upload photos

```sh
immich upload --skip-hash --album --recursive directory/
```
