From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixVersion.nix_2_3: Remove
Date: Sun, 04 Dec 2022 00:07:51 +0000
Message-ID: <204371.c1336283158@nixpkgs.nixlore.dev>
In-Reply-To: <204371@nixpkgs.nixlore.dev>
References: <204371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204371#issuecomment-1336283158
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- @chkno Can you port `nixos-option` to a more recent nix version, please?
- @Mic92 Removes pythonix, because it is archived and pinned to `nix_2_3`.
- @t184256 Removes `python3.pkgs.nixpkgs`, because it depends on pythonix
