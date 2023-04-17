From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dropbox: 11.36.0 -> 11.36.1
Date: Mon, 17 Apr 2023 07:02:57 +0000
Message-ID: <226595.c1510811252@nixpkgs.nixlore.dev>
In-Reply-To: <226595@nixpkgs.nixlore.dev>
References: <226595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226595#issuecomment-1510811252
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm it seemed like such a trivial update, but maestral complains `Could not find a version that satisfies the requirement dropbox<12.0,>=11.28.0 (from maestral) (from versions: none)`. https://github.com/dropbox/dropbox-sdk-python/issues/465
