From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxManualConfig: install GDB scripts
Date: Mon, 20 Mar 2023 15:49:35 +0000
Message-ID: <221707.c1476486874@nixpkgs.nixlore.dev>
In-Reply-To: <221707@nixpkgs.nixlore.dev>
References: <221707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221707#issuecomment-1476486874
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, getting that working with all the kernel versions we support and all the ways of loading the scripts into GDB was a lot more involved than I expected, but it works now.

I've updated the commit messages with explanations for the new changes, and what testing I've done.
