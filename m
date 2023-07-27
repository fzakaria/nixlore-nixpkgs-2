From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nushell: 0.82.0 -> 0.83.0
Date: Thu, 27 Jul 2023 08:17:57 +0000
Message-ID: <245494.c1653124523@nixpkgs.nixlore.dev>
In-Reply-To: <245494@nixpkgs.nixlore.dev>
References: <245494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245494#issuecomment-1653124523
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also packaged a plugin called query that enables easy manipulation of html, json, xml
https://github.com/NixOS/nixpkgs/pull/245682
It needs to be updated as well on every version upgrade.
At some point I need to make a custom function to update both of these together.
Just saying this here for anyone else doing a nushell update (in case they have time, no worries if it's too much of a pain).
