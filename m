From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] meilisearch: 0.9.0 -> 0.21.1
Date: Fri, 03 Sep 2021 03:40:52 +0000
Message-ID: <136353.c912230471@nixpkgs.nixlore.dev>
In-Reply-To: <136353@nixpkgs.nixlore.dev>
References: <136353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136353#issuecomment-912230471
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added a global buildInputs into buildRustCrate for libiconv
I've also added a small dummy mkDerivation to change the meilisearch name.
