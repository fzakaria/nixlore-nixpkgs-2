From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld.gold doesn't understand .note.gnu.property section in crt1.o
Date: Wed, 22 Sep 2021 20:04:58 +0000
Message-ID: <134700.c925288750@nixpkgs.nixlore.dev>
In-Reply-To: <134700@nixpkgs.nixlore.dev>
References: <134700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134700#issuecomment-925288750
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried https://github.com/NixOS/nixpkgs/pull/134195 but that doesn't seem to fix it for me. It leads to a lot of warnings when building some custom packages so curious about a solution.
