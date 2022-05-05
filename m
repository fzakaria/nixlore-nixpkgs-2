From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iOS cross compilation broken
Date: Thu, 05 May 2022 14:52:41 +0000
Message-ID: <171537.c1118652668@nixpkgs.nixlore.dev>
In-Reply-To: <171537@nixpkgs.nixlore.dev>
References: <171537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171537#issuecomment-1118652668
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a workaround! It seems I get past building simple packages with `nixpkgs` pointing exactly at the merge commit from this PR https://github.com/NixOS/nixpkgs/pull/110101

Hopefully this also points into the direction of an actual solution!
