From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [next] rustPlatform.buildRustPackage: fix cross compiling auditable packages
Date: Thu, 12 Jan 2023 21:28:59 +0000
Message-ID: <210394.c1381014450@nixpkgs.nixlore.dev>
In-Reply-To: <210394@nixpkgs.nixlore.dev>
References: <210394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210394#issuecomment-1381014450
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this fixes the build closure. Build isn't fully done yet but I trust it'll pass on my side too.
