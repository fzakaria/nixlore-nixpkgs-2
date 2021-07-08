From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: add PGO support
Date: Thu, 08 Jul 2021 15:41:04 +0000
Message-ID: <129503.c876544192@nixpkgs.nixlore.dev>
In-Reply-To: <129503@nixpkgs.nixlore.dev>
References: <129503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129503#issuecomment-876544192
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [Gentoo ebuild](https://gitweb.gentoo.org/repo/gentoo.git/tree/www-client/firefox/firefox-89.0.2.ebuild) adds `MOZ_PGO=1` which we don't; that sounds important. Rebuilding...
