From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordpress: remove bundled plugins and themes
Date: Sun, 15 Jan 2023 12:46:24 +0000
Message-ID: <210873.c1383142107@nixpkgs.nixlore.dev>
In-Reply-To: <210873@nixpkgs.nixlore.dev>
References: <210873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210873#issuecomment-1383142107
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to open the Wordpress site I get the error message `The theme directory "twentytwentythree" does not exist.` So it looks like we first have to merge https://github.com/NixOS/nixpkgs/pull/210686 before this one works
