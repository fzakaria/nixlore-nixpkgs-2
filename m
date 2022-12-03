From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/profiles/base: install vim w/nix-syntax plugin
Date: Sat, 03 Dec 2022 15:06:24 +0000
Message-ID: <201380.c1336178267@nixpkgs.nixlore.dev>
In-Reply-To: <201380@nixpkgs.nixlore.dev>
References: <201380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201380#issuecomment-1336178267
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ncfavier TIL, thanks! Indeed, this doesn't cause a significant increase of size, we're still at 877M now.

I'd be in favor of merging it, we can still remove it again if vim actually includes Nix integration.
