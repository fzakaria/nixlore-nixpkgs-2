From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: Make configurePlatforms control env vars instead
Date: Thu, 21 Sep 2023 04:34:26 +0000
Message-ID: <240637.c1728760508@nixpkgs.nixlore.dev>
In-Reply-To: <240637@nixpkgs.nixlore.dev>
References: <240637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240637#issuecomment-1728760508
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't believe this will be worth it and will instead will cause a lot more work because many build systems don't use the env vars
