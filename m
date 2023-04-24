From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wine: tweak update script; winePackages.stable: 8.0 -> 8.0.1, winePackages.{unstable,staging}: 8.5 -> 8.7
Date: Mon, 24 Apr 2023 21:00:19 +0000
Message-ID: <227785.c1520818701@nixpkgs.nixlore.dev>
In-Reply-To: <227785@nixpkgs.nixlore.dev>
References: <227785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227785#issuecomment-1520818701
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stripped the unstable/staging updates for now; chances are the problem resolves itself (in 8.7) at the end of the week and a separate PR can be made then. The update script should correctly update gecko then as well.
