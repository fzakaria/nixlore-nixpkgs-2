From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `50-user.conf` fontconfig file no longer generated
Date: Mon, 17 Aug 2020 19:33:25 +0000
Message-ID: <95712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95712
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When `fonts.fontconfig.includeUserConf` is set `50-user.conf` file should be placed somewhere under /etc/fonts.

**Expected behavior**

I expect `50-user.conf` to exist under /etc/fonts.

**Screenshots**

N/A

**Additional context**

N/A

**Notify maintainers**

**Metadata**

nixpkgs revision: https://github.com/NixOS/nixpkgs/commit/16fc531784ac226fb268cc59ad573d2746c109c1

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95712
