From: "pborzenkov" <pborzenkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Calibre-web package and service
Date: Mon, 22 Feb 2021 11:47:20 +0000
Message-ID: <112430.c783317736@nixpkgs.nixlore.dev>
In-Reply-To: <112430@nixpkgs.nixlore.dev>
References: <112430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112430#issuecomment-783317736
X-GitHub-Login: pborzenkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ambroisie Yeah, I've seen the issue. I hope it gets implemented, so the configuration process won't need to modify the DB. Until then, it looks like the only way to configure `calibre-web` declaratively is gonna be via `sqlite3`...
