From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.skytemple-rust: fix for Darwin
Date: Sun, 18 Jul 2021 20:00:27 +0000
Message-ID: <130549.c882109564@nixpkgs.nixlore.dev>
In-Reply-To: <130549@nixpkgs.nixlore.dev>
References: <130549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130549#issuecomment-882109564
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder, why `python38Packages.skytemple-files` fails to build? Could you provide build log for `skytemple-files`?

I don't believe this PR affects those builds, as in they already wouldn't build on MacOS like you mentioned.
