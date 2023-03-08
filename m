From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/trivial: add `on`
Date: Wed, 08 Mar 2023 12:55:51 +0000
Message-ID: <219742.c1460111209@nixpkgs.nixlore.dev>
In-Reply-To: <219742@nixpkgs.nixlore.dev>
References: <219742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219742#issuecomment-1460111209
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What are the concrete use cases for this function, in Nixpkgs and third-party repos? I'm worried that using such a function would make it harder to read and understand Nix code that could work fine without it too.
