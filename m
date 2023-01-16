From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_"bash:_export:_`RANL=C4=B0B=3Dranlib':_not_a_valid_identifi?= =?utf-8?q?er"_error_on_any_nix-shell_operation?=
Date: Mon, 16 Jan 2023 18:26:40 +0000
Message-ID: <203914.c1384421835@nixpkgs.nixlore.dev>
In-Reply-To: <203914@nixpkgs.nixlore.dev>
References: <203914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203914#issuecomment-1384421835
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a note: that's a Turkish upper-case dotted I in the variable definition: https://en.wikipedia.org/wiki/%C4%B0 and https://en.wikipedia.org/wiki/Dotted_and_dotless_I_in_computing

It needs to be the ASCII upper-case I. (U+0049)
