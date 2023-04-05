From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jaxlib-build: share fetch derivation between different build derivations
Date: Wed, 05 Apr 2023 17:56:50 +0000
Message-ID: <221390.c1497894308@nixpkgs.nixlore.dev>
In-Reply-To: <221390@nixpkgs.nixlore.dev>
References: <221390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221390#issuecomment-1497894308
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have a sense of why it's failing in this PR, but not when I tested it in https://github.com/NixOS/nixpkgs/pull/219778? AFAIU I used the same code as you, although I did have to update the hash value.
