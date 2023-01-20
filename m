From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] [RFC 140 2b] `pkgs/by-name`: Automated migration
Date: Fri, 20 Jan 2023 21:44:43 +0000
Message-ID: <211832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211832
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Context

This is the [second part](https://github.com/NixOS/rfcs/blob/master/rfcs/0140-simple-package-paths.md#pr-2-automated-migration) of the implementation of the accepted [RFC 140](https://github.com/NixOS/rfcs/pull/140), the automated migration. The first part is already done and can be found here: https://github.com/NixOS/nixpkgs/pull/237439.

The plan for the second part can be found here: https://github.com/NixOS/nixpkgs/issues/258650

This is hopefully only the first of many quality-of-life improvements to Nixpkgs by the [Nixpkgs Architecture Team](https://nixos.org/community/teams/nixpkgs-architecture).

This PR is currently an old draft of the implementation, using [a slightly hacky tool](https://github.com/nixpkgs-architecture/nix-spp) to do it. Will be updated after part 1 is done.

## TODO

- [ ] Update the manual migration guidelines added in https://github.com/NixOS/nixpkgs/pull/254632

---
GitHub: https://github.com/NixOS/nixpkgs/pull/211832
base-commit: 287b071e9a7130cacf7664e5c69ec3a889b800f8
