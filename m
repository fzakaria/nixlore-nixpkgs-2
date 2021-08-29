From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ipfs: increase UDP buffer size
Date: Sun, 29 Aug 2021 01:21:35 +0000
Message-ID: <135850.c907712745@nixpkgs.nixlore.dev>
In-Reply-To: <135850@nixpkgs.nixlore.dev>
References: <135850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135850#issuecomment-907712745
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got a "hack" with the mkOverride function, I'm creating an `mkAtLeast` function.
I'm not sure what I'm doing is working, but when you have a moment, @Luflosi I'm curious to know what you think.
