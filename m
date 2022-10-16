From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Upgade request: code-server: 4.0.1 -> 4.7.1
Date: Sun, 16 Oct 2022 07:33:02 +0000
Message-ID: <196247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196247
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `code-server` package has been out-of-date for a while now, but now the very nice [Nix IDE plugin](https://marketplace.visualstudio.com/items?itemName=jnoortheen.nix-ide) has broken due to its age:
```
Activating extension 'jnoortheen.nix-ide' failed: The language client requires VS Code version ^1.67.0 but received version 1.63.0.
```
###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: code-server

current version: 4.0.1
desired version: 4.7.1

###### Notify maintainers

maintainers: @offlinehacker

###### Note for maintainers

Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196247
