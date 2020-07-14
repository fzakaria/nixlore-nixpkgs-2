From: "pgaskin" <pgaskin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kepubify: Update my GitHub username
Date: Tue, 14 Jul 2020 20:41:15 +0000
Message-ID: <93147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93147
X-GitHub-Login: pgaskin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I changed my GitHub username from @geek1011 to @pgaskin.

Note that I'm also [releasing](https://cloud.drone.io/pgaskin/kepubify/151/5/1) [v3.1.4](https://github.com/pgaskin/kepubify/releases/tag/v3.1.4), but I'll leave that to @r-ryantm to update.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/93147
base-commit: a4c7c2ab302042251aed5bba20b8c435d55fea21
