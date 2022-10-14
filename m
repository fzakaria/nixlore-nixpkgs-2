From: "sheldonneuberger-sc" <sheldonneuberger-sc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: fix darwin ndk symlink
Date: Fri, 14 Oct 2022 20:53:07 +0000
Message-ID: <195752.c1279454789@nixpkgs.nixlore.dev>
In-Reply-To: <195752@nixpkgs.nixlore.dev>
References: <195752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195752#issuecomment-1279454789
X-GitHub-Login: sheldonneuberger-sc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good idea, I added a couple more directory checks and now the whole patch runs fine on darwin and linux.
