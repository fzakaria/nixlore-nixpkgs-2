From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: backport tpm fixes
Date: Fri, 03 Feb 2023 17:00:35 +0000
Message-ID: <214383.c1416147047@nixpkgs.nixlore.dev>
In-Reply-To: <214383@nixpkgs.nixlore.dev>
References: <214383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214383#issuecomment-1416147047
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I see, the systemd version in [staging-22.11](https://github.com/NixOS/nixpkgs/blob/staging-21.11/pkgs/os-specific/linux/systemd/default.nix#L125) is too old though, not in 21.11 sorry. 🤔 how was that even possible?
