From: "dan4ik605743" <dan4ik605743@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode-extensions.ms-vscode.cpptools: not work
Date: Fri, 01 Apr 2022 10:00:56 +0000
Message-ID: <166797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166797
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
OpenDebug does not work.

### Steps To Reproduce
1. install vscode-cpptools
2. check working opendebug
3. -> not work

### Screenshots
![image](https://user-images.githubusercontent.com/86075850/161241491-40f08bf9-9fae-4942-bf85-9824ca186e20.png)

### Notify maintainers
@jraygauthier

### Metadata
```console
λ ~ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.27-xanmod1-tt, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - nixpkgs: `/nix/store/f71alr07xb2swc37fiqjr5h416qcs6wr-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166797
