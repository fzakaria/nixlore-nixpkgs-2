From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [unityhub] Failed to initialize Unity graphics
Date: Sun, 01 Nov 2020 01:41:28 +0000
Message-ID: <102307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102307
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After recent nixos rebuild --upgrade Unity doesn't starts anymore.

**To Reproduce**
Start any unity project using any unity version (tested with 2019, 2020 LTS, and 2020 beta versions)

**Expected behavior**
Start Unity engine.

**Screenshots**
![image](https://user-images.githubusercontent.com/7820865/97793342-7463b500-1bc9-11eb-81b3-c2ad39951f6e.png)


**Additional context**
Tested using unityhub stable and unstable

**Notify maintainers**
@tesq0 @mkg20001 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.69, NixOS, 21.03pre249162.1dc37370c48 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.8`
 - channels(greg): `"home-manager, nixos-21.03pre249162.1dc37370c48"`
 - channels(root): `"nixos-21.03pre249162.1dc37370c48"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
attribute: unityhub
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102307
