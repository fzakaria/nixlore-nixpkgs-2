From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] c2FmZQ: init at 0.4.8
Date: Thu, 26 Oct 2023 10:04:03 +0000
Message-ID: <258558.c1780806263@nixpkgs.nixlore.dev>
In-Reply-To: <258558@nixpkgs.nixlore.dev>
References: <258558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258558#issuecomment-1780806263
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

9hp71n helpfully pointed out on matrix that these paths have uppercase letters in them
```
nixos/modules/services/web-apps/c2FmZQ-server.md
nixos/modules/services/web-apps/c2FmZQ-server.nix
nixos/tests/c2FmZQ.nix
pkgs/by-name/c2/c2FmZQ/package.nix
```

https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#file-naming-and-organisation:

> Names of files and directories should be in lowercase, with dashes between words — not in camel case. For instance, it should be all-packages.nix, not allPackages.nix or AllPackages.nix.
