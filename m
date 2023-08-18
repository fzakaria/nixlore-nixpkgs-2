From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cava: add SDL2 library, Pipewire and OpenGL during build
Date: Fri, 18 Aug 2023 12:20:58 +0000
Message-ID: <249930.r1584468000@nixpkgs.nixlore.dev>
In-Reply-To: <249930@nixpkgs.nixlore.dev>
References: <249930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249930#pullrequestreview-1584468000
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would say this should be called "withSDL2" instead of enable, since there is no enabling being done.
