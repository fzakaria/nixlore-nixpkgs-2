From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] transformers: 4.33.2 -> 4.34.0
Date: Thu, 05 Oct 2023 22:15:20 +0000
Message-ID: <259248.c1749729980@nixpkgs.nixlore.dev>
In-Reply-To: <259248@nixpkgs.nixlore.dev>
References: <259248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259248#issuecomment-1749729980
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the names of the commits need to be
`python311Packages.tokenizers: 0.13.3 -> 0.14.0`
and same for the transformers, otherwise ofborg doesn't build the new packages.
