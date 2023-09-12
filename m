From: "Starbuck5" <Starbuck5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: python310Packages.pygame-ce
Date: Tue, 12 Sep 2023 06:52:04 +0000
Message-ID: <250417.c1715104444@nixpkgs.nixlore.dev>
In-Reply-To: <250417@nixpkgs.nixlore.dev>
References: <250417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250417#issuecomment-1715104444
X-GitHub-Login: Starbuck5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I'm one of the pygame-ce authors and just happened to stumble across this today. ^SDL2_gfx is not needed for the compilation, pygame-ce's source code has it bundled in.
