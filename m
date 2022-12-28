From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please remove the game assets from Wargus
Date: Wed, 28 Dec 2022 20:12:25 +0000
Message-ID: <208078.c1366892607@nixpkgs.nixlore.dev>
In-Reply-To: <208078@nixpkgs.nixlore.dev>
References: <208078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208078#issuecomment-1366892607
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be fixed by specify the fixed-output assets with `requireFile` ([example](https://git.sr.ht/~ehmry/sm64pc/tree/master/item/default.nix)).
