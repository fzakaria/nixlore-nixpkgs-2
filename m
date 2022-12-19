From: "ArtixBTW" <ArtixBTW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcord: init at 4.1.1
Date: Mon, 19 Dec 2022 19:45:38 +0000
Message-ID: <204031.c1358170162@nixpkgs.nixlore.dev>
In-Reply-To: <204031@nixpkgs.nixlore.dev>
References: <204031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204031#issuecomment-1358170162
X-GitHub-Login: ArtixBTW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this package needs `xdg-utils` in the $PATH or else links won't open.
