From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_"bash:_export:_`RANL=C4=B0B=3Dranlib':_not_a_valid_identifi?= =?utf-8?q?er"_error_on_any_nix-shell_operation?=
Date: Sun, 08 Sep 2024 15:41:18 +0000
Message-ID: <203914.c2336730949@nixpkgs.nixlore.dev>
In-Reply-To: <203914@nixpkgs.nixlore.dev>
References: <203914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203914#issuecomment-2336730949
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Artturin sorry for bothering but i have same error and this is my output `cmd=ranlib echo "${cmd^^}" RANLİB` how can i solve this

Maybe `LC_ALL=en_US.UTF-8 *nix command*`
