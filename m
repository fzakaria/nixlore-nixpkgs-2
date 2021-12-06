From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.menhirLib: 20211012 -> 20211128
Date: Mon, 06 Dec 2021 09:01:37 +0000
Message-ID: <148594.c986571086@nixpkgs.nixlore.dev>
In-Reply-To: <148594@nixpkgs.nixlore.dev>
References: <148594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148594#issuecomment-986571086
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks the checks of `dolmen` (see: https://github.com/Gbury/dolmen/commit/7cd59bbeaa536056d19facdbdc724b104e891732). You may want to disable them.
