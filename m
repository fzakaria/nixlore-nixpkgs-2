From: "genofire" <genofire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vector: broken geoip support
Date: Thu, 22 Jun 2023 07:13:01 +0000
Message-ID: <239127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239127
X-GitHub-Login: genofire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Definie [enrichment_tables](https://vector.dev/docs/reference/configuration/global-options/#enrichment_tables.geoip) with `type: geoip` in configuration
2. ...
3. ...

### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@thoughtpolice 
@happysalada 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/239127
