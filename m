From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bcachefs: EOL kernel, out of date, unstable.
Date: Wed, 05 May 2021 09:36:03 +0000
Message-ID: <121767.c832552095@nixpkgs.nixlore.dev>
In-Reply-To: <121767@nixpkgs.nixlore.dev>
References: <121767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121767#issuecomment-832552095
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Frankly if it was my choice I would have removed bcachefs support from NixOS and instead maintained a wiki page with exact instructions on how to set it up. Having it available normally implies a level of stability that simply isn't provided by upstream; and I don't see how someone would run bcachefs without closely watching what happens upstream anyway.
