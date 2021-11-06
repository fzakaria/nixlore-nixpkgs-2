From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nix_2_4: 2.4pre-rc1 -> 2.4
Date: Sat, 06 Nov 2021 10:36:33 +0000
Message-ID: <144831.c962431586@nixpkgs.nixlore.dev>
In-Reply-To: <144831@nixpkgs.nixlore.dev>
References: <144831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144831#issuecomment-962431586
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer if the regression of https://github.com/NixOS/nix/issues/5495 could be fixed in a 2.4.x point release, and we wait upgrading nixpkgs till that's ruled out, instead of having yet another `nix*` attribute that isn't compatible with all in nixpkgs.
