From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: enable security hardening flags
Date: Sun, 31 Jan 2021 17:48:19 +0000
Message-ID: <104091.c770420822@nixpkgs.nixlore.dev>
In-Reply-To: <104091@nixpkgs.nixlore.dev>
References: <104091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104091#issuecomment-770420822
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you elaborate on why it would be easier to base on master? Where is staging on https://hydra.nixos.org/? Is there a way to automatically diff build failures on Hydra?

I am planning to rewrite the commit message later after everything works.

Building on just x86_64-linux and i686-linux will be fine for now.
