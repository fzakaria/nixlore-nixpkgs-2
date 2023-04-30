From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.jinja2: don't build offline documentation by default
Date: Sun, 30 Apr 2023 11:43:43 +0000
Message-ID: <229097.c1529004609@nixpkgs.nixlore.dev>
In-Reply-To: <229097@nixpkgs.nixlore.dev>
References: <229097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229097#issuecomment-1529004609
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed with that last one, until we know for sure why having documentation caused breakage, it might be good to make the default false and enable for certain package where we know everything works.
