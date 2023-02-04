From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: set groff mdoc os registers properly
Date: Sat, 04 Feb 2023 21:18:05 +0000
Message-ID: <214307.c1416852247@nixpkgs.nixlore.dev>
In-Reply-To: <214307@nixpkgs.nixlore.dev>
References: <214307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214307#issuecomment-1416852247
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> not sure what to do with that knowledge to be honest. groff was explicitly set to `Nixpkgs` because nixos is just one user of nixpkgs, mandoc went the other way.

@sternenseemann can we make mandoc say "Nixpkgs" too? (In the general case — these pages should still say "NixOS" ideally since they're for the NixOS tools.) (The person who originally set that doesn't seem to be active any more.)
