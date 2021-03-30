From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amarok,borg: split doc into separate output
Date: Tue, 30 Mar 2021 09:52:31 +0000
Message-ID: <117945.c810084333@nixpkgs.nixlore.dev>
In-Reply-To: <117945@nixpkgs.nixlore.dev>
References: <117945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117945#issuecomment-810084333
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to relate to the `documentation.doc.enable` option and works for packages in `environment.systemPackages`.

https://github.com/NixOS/nixpkgs/blob/857c9ace86e313270415629040136a8442e0607b/nixos/modules/misc/documentation.nix#L251-L254
