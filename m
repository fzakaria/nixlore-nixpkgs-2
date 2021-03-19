From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_how_to_install_libmysqlclient.so.18_on_nixos20.09=EF=BC=9F?=
Date: Fri, 19 Mar 2021 15:13:15 +0000
Message-ID: <116835.c802905449@nixpkgs.nixlore.dev>
In-Reply-To: <116835@nixpkgs.nixlore.dev>
References: <116835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116835#issuecomment-802905449
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is from an old version of mysql. You can try `nix-build channel:nixos-19.03 -A mysql55`
