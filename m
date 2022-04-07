From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL2: retain libSDL2main.a
Date: Thu, 07 Apr 2022 15:56:14 +0000
Message-ID: <149601.c1091909445@nixpkgs.nixlore.dev>
In-Reply-To: <149601@nixpkgs.nixlore.dev>
References: <149601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149601#issuecomment-1091909445
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is there any update on this? i am asking because i wanted to compile a S2 clone, which uses SDL2 and looks for the 'libSDL2main.a' file vla cmake. `withStatic` can be used as workaround, but it requires me to recompile SDL2 on my machine which is really annoying.
