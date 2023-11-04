From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: ignore redundant fallbackToPassword (systemd-initrd)
Date: Sat, 04 Nov 2023 22:51:58 +0000
Message-ID: <195758.c1793573560@nixpkgs.nixlore.dev>
In-Reply-To: <195758@nixpkgs.nixlore.dev>
References: <195758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195758#issuecomment-1793573560
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I don't know how to do that either, since we can't use `mkIf` for an option default.
