From: "xel" <xel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] countryfetch: init at unstable-2022-03-11
Date: Mon, 20 Mar 2023 13:38:16 +0000
Message-ID: <222194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222194
X-GitHub-Login: xel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

- Added new package `countryfetch` at version `unstable-2023-03-18`
- `countryfetch` is a CLI tool to fetch information about countries, including their flags as ASCII art. More information can be found on the [project's GitHub page](https://github.com/CondensedMilk7/countryfetch).

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested basic functionality of the `countryfetch` binary
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/222194
base-commit: 4dc8a5c2dcb80cbdd00b4010d41a75dd26379e86
