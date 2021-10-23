From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2021-10-15
Date: Sat, 23 Oct 2021 11:55:17 +0000
Message-ID: <141684.c950141438@nixpkgs.nixlore.dev>
In-Reply-To: <141684@nixpkgs.nixlore.dev>
References: <141684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141684#issuecomment-950141438
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm checking if the building of rust executable is still problematic (doing a bisect for it)
checking commit ba27c02 (the commit after all the python upgrades, I'm hoping this commit will be okay). Trying to build alacritty.
