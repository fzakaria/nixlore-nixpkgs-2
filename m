From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glib: add man pages, make bash completion work
Date: Mon, 01 Aug 2022 13:06:03 +0000
Message-ID: <182054.c1201176735@nixpkgs.nixlore.dev>
In-Reply-To: <182054@nixpkgs.nixlore.dev>
References: <182054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182054#issuecomment-1201176735
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the aarch64-darwin logs. I don't see any significant difference between failing and successful build. I tried to rebase on current nixos-unstable to check, whether it helps.

@ofborg build glib
