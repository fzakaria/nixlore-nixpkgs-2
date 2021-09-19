From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixopsUnstable --version doesn't display a version
Date: Sun, 19 Sep 2021 21:16:14 +0000
Message-ID: <138575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138575
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The nixopsUnstable version is not set correctly.

### Steps To Reproduce
```
$ nix run nixpkgs#nixopsUnstable -- --version
NixOps @version@
```
### Expected behavior

It should show the version.

### Notify maintainers

@adisbladis @aminechikhaoui @eelco @rob @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138575
