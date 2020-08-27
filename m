From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pinentry-tty: skip build qt5 and gtk2 libraries
Date: Thu, 27 Aug 2020 17:15:58 +0000
Message-ID: <96306.c682081359@nixpkgs.nixlore.dev>
In-Reply-To: <96306@nixpkgs.nixlore.dev>
References: <96306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96306#issuecomment-682081359
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you do anything weird (some override deep in the chain) on that server, that causes pinentry to be rebuilt? It should be in the cache…
