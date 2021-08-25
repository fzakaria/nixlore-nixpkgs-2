From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keycloak service is broken in recent nixpkgs
Date: Wed, 25 Aug 2021 11:47:33 +0000
Message-ID: <135313.c905427407@nixpkgs.nixlore.dev>
In-Reply-To: <135313@nixpkgs.nixlore.dev>
References: <135313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135313#issuecomment-905427407
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not overriding the PostgreSQL package in my Keycloak config, nor anywhere else in the system's config. Neither am I explicitly setting `stateVersion`. What `stateVersion` should I be setting on current `nixpkgs-unstable`?
