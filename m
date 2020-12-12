From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tinc: add reload command
Date: Sat, 12 Dec 2020 09:07:29 +0000
Message-ID: <106715.c743727388@nixpkgs.nixlore.dev>
In-Reply-To: <106715@nixpkgs.nixlore.dev>
References: <106715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106715#issuecomment-743727388
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In classic tinc I think this was possible with kill SIGUSR1, do we want to support that also?
Otherwise this looks fine.
