From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Alegreya
Date: Mon, 15 Jun 2020 21:30:00 +0000
Message-ID: <90245.c644400759@nixpkgs.nixlore.dev>
In-Reply-To: <90245@nixpkgs.nixlore.dev>
References: <90245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90245#issuecomment-644400759
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Things changed:
* replaced fetchzip with mkDerivation
* now fetches from the foundry's github repo instead of their website
* which means it now has a proper version
