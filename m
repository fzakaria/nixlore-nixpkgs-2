From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] temporal-cli: fix missing meta.platforms preventing Hydra builds
Date: Sat, 15 Jul 2023 13:30:34 +0000
Message-ID: <243518.c1636769475@nixpkgs.nixlore.dev>
In-Reply-To: <243518@nixpkgs.nixlore.dev>
References: <243518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243518#issuecomment-1636769475
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not work according to ofborg. Maybe you just need `meta.platforms` instead of these attributes?
