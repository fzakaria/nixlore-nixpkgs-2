From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "coreutils: 8.32 -> 9.0" for darwin only
Date: Sat, 30 Oct 2021 05:04:37 +0000
Message-ID: <142836.c955149244@nixpkgs.nixlore.dev>
In-Reply-To: <142836@nixpkgs.nixlore.dev>
References: <142836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142836#issuecomment-955149244
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

originally PR https://github.com/NixOS/nixpkgs/pull/143097 switched coreutils for darwin as well. I had tested the rust issuer with that PR.
I just double checked again though and it seems that PR doesn't do anything to darwin.
Let me make a PR.
