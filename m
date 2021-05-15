From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] TEST: reformat all nix files with nixpkgs-fmt
Date: Sat, 15 May 2021 13:57:35 +0000
Message-ID: <121490.c841662930@nixpkgs.nixlore.dev>
In-Reply-To: <121490@nixpkgs.nixlore.dev>
References: <121490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121490#issuecomment-841662930
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built nixpkgs-fmt from master and ran `find . -name "*.nix" -exec /nix/store/askqcqa4mrblhpgyks60hxiph8c61haj-nixpkgs-fmt-1.2.0/bin/nixpkgs-fmt {} \;` on fresh master.
