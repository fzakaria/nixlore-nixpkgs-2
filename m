From: "betalars" <betalars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noto-fonts-lgc-plus: init at 20201206-phase3
Date: Wed, 30 Nov 2022 12:42:54 +0000
Message-ID: <201951.c1332087420@nixpkgs.nixlore.dev>
In-Reply-To: <201951@nixpkgs.nixlore.dev>
References: <201951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201951#issuecomment-1332087420
X-GitHub-Login: betalars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also: having some "black-magic" options, that automagically fix issues with software weirdness on nixos is neither a bad nor an unusual thing if you ask me.

see:
- `programs.steam.enable = true;`
- `programs.ausweisapp.openFirewall`
for instance
