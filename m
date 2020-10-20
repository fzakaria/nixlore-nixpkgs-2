From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox: add ltoSupport and enable it by default
Date: Tue, 20 Oct 2020 19:14:51 +0000
Message-ID: <99922.c713081222@nixpkgs.nixlore.dev>
In-Reply-To: <99922@nixpkgs.nixlore.dev>
References: <99922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99922#issuecomment-713081222
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LTO should not have that much of an impact on that front. PGO might have an impact but we haven't added that yet.
