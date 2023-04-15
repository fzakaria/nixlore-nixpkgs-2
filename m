From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meson: 1.0.0 -> 1.1.0
Date: Sat, 15 Apr 2023 17:38:28 +0000
Message-ID: <226265.c1509903576@nixpkgs.nixlore.dev>
In-Reply-To: <226265@nixpkgs.nixlore.dev>
References: <226265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226265#issuecomment-1509903576
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Sounds like](https://mesonbuild.com/Release-notes-for-1-1-0.html#meson-install-now-supports-userpreferred-root-elevation-tools) these hacks might no longer be necessary:

https://github.com/NixOS/nixpkgs/blob/ea734f4e9a5c3ea7370ab6fe83de3b89f0a93492/pkgs/os-specific/linux/power-profiles-daemon/default.nix#L107-L115
