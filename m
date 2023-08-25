From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stm32cubemx: 6.8.1 -> 6.9.1
Date: Fri, 25 Aug 2023 11:58:05 +0000
Message-ID: <250527.c1693243617@nixpkgs.nixlore.dev>
In-Reply-To: <250527@nixpkgs.nixlore.dev>
References: <250527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250527#issuecomment-1693243617
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you please show me where it says this has to be committed separately? 

In the section of manual about `meta.maintainers`:

> . . . There is no restriction to becoming a maintainer, just add yourself to that list in a separate commit titled "maintainers: add alice” in the same pull request . . .

Source: https://nixos.org/manual/nixpkgs/stable/#var-meta-maintainers

> Because I don't see it mentioned

Solved, I believe.

> and I see a lot of recent commits to the maintainers file with other files changed in the same commit. 

Can you precisely point me such commits? Because this is a very known and old policy of Nixpkgs - from the times the documentation was written in Docbook.
