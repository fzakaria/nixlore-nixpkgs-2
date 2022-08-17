From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ryujinx: Add dependencies for the Avalonia UI
Date: Wed, 17 Aug 2022 07:36:07 +0000
Message-ID: <187070.r1075188615@nixpkgs.nixlore.dev>
In-Reply-To: <187070@nixpkgs.nixlore.dev>
References: <187070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187070#pullrequestreview-1075188615
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks! This works fine for me. Because I use sway, I had to run it with `GDK_BACKEND=x11 SDL_VIDEODRIVER=x11`, but that also is the case for the regular frontend.

Reviewed-by: sbruder <sbruder@users.noreply.github.com>
