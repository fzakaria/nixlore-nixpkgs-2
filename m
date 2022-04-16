From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] qt5: inherit stdenv for modules and override gcc version for qt512 and qt514
Date: Sat, 16 Apr 2022 15:56:59 +0000
Message-ID: <168869.c1100696343@nixpkgs.nixlore.dev>
In-Reply-To: <168869@nixpkgs.nixlore.dev>
References: <168869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168869#issuecomment-1100696343
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change the override to be gcc10 for x86_64 and gcc9 otherwise
