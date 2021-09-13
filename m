From: "jkozak" <jkozak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild switch` fails but `nixos-install` succeeds (on separate root partition)
Date: Mon, 13 Sep 2021 21:12:26 +0000
Message-ID: <137547.c918581039@nixpkgs.nixlore.dev>
In-Reply-To: <137547@nixpkgs.nixlore.dev>
References: <137547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137547#issuecomment-918581039
X-GitHub-Login: jkozak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just did `nixos-rebuild switch` and the problem has cleared itself up.  The `locale` error message has also disappeared.
