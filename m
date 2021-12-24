From: "jpdoyle" <jpdoyle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ocamlfind printconf destdir` is in `/nix/store` after 21.11 update
Date: Fri, 24 Dec 2021 17:47:20 +0000
Message-ID: <152028.c1000907903@nixpkgs.nixlore.dev>
In-Reply-To: <152028@nixpkgs.nixlore.dev>
References: <152028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152028#issuecomment-1000907903
X-GitHub-Login: jpdoyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My current hypothesis is that it has something to do with https://github.com/NixOS/nixpkgs/commit/e98be5d5e09cd1c43789cba9d681cf0799d2e957 -- @symphorien any ideas?
