From: "ChanceHarrison" <ChanceHarrison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ferretdb: 0.7.1 -> 0.9.0
Date: Sat, 04 Feb 2023 22:56:53 +0000
Message-ID: <202559.r1284123605@nixpkgs.nixlore.dev>
In-Reply-To: <202559@nixpkgs.nixlore.dev>
References: <202559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202559#pullrequestreview-1284123605
X-GitHub-Login: ChanceHarrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

+1 LGTM

```
[~/nixpkgs]$ nix run nixpkgs#nixpkgs-review pr 202559
...
1 package built:
ferretdb
...
[nix-shell:~/.cache/nixpkgs-review/pr-202559-1]$ ferretdb --version
version: v0.9.0
commit: unknown
branch: unknown
dirty: false
package: nixpkgs
debugBuild: false
```

Reviewed-by: ChanceHarrison <ChanceHarrison@users.noreply.github.com>
