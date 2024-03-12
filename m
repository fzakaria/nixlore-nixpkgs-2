From: "vimpostor" <vimpostor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.full: unlink qmake6
Date: Tue, 12 Mar 2024 10:45:02 +0000
Message-ID: <239973.c1991343103@nixpkgs.nixlore.dev>
In-Reply-To: <239973@nixpkgs.nixlore.dev>
References: <239973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239973#issuecomment-1991343103
X-GitHub-Login: vimpostor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for clearing that up, makes sense. Although it is a bit cumbersome, that you then no longer can do a simple `nix-shell -p qt6.qtbase qt6.qtdeclarative` and have everything working.
