From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pueue: 0.12.2 -> 1.0.1
Date: Sat, 28 Aug 2021 02:17:55 +0000
Message-ID: <135845.c907551921@nixpkgs.nixlore.dev>
In-Reply-To: <135845@nixpkgs.nixlore.dev>
References: <135845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135845#issuecomment-907551921
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is indeed a compilation failure. Looking into it, the clap dependency has only done beta releases. I'm going to leave this open until they update the version again.
