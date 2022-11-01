From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client segfaults at startup
Date: Tue, 01 Nov 2022 13:56:22 +0000
Message-ID: <198535.c1298548230@nixpkgs.nixlore.dev>
In-Reply-To: <198535@nixpkgs.nixlore.dev>
References: <198535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198535#issuecomment-1298548230
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related:
* https://github.com/NixOS/nixpkgs/issues/114468
* 788119f78101a10b2c58de0690c23572ac348076

Also, I seem to remember seeing something about a Qt/QML cache fix in nixpkgs recently, like a more general fix than the above, but I can't seem to find it. (`~/.cache/Nextcloud` contains only QML cache files on one of my systems.)
