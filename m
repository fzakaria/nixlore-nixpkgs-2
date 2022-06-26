From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fontconfig: add fonts.fontconfig.hinting.style option
Date: Sun, 26 Jun 2022 15:37:13 +0000
Message-ID: <179175.c1166566864@nixpkgs.nixlore.dev>
In-Reply-To: <179175@nixpkgs.nixlore.dev>
References: <179175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179175#issuecomment-1166566864
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The best I can tell, the option has been removed because it used bad default: https://github.com/NixOS/nixpkgs/commit/65592837b6e62fb555d6e8c891f347428886c4f2#diff-2cc1ebec924ee6b2fd4ce58e247e7cefd9b2b2fa3d3ded59c4f0c01bdb5cc023L305

Thanks @jtojnar.

I think there is no problem reintroducing them, as long as the default is sane now.
