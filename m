From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma5: enable dconf by default
Date: Thu, 06 Apr 2023 19:06:57 +0000
Message-ID: <196017.c1499498137@nixpkgs.nixlore.dev>
In-Reply-To: <196017@nixpkgs.nixlore.dev>
References: <196017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196017#issuecomment-1499498137
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, looks like it's actually a separate Breeze regression, tracked here: https://bugs.kde.org/show_bug.cgi?id=468203

I'm going to close this one and see if I can cherry-pick the fix from upstream when that's done.
