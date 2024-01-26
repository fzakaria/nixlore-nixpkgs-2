From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/test-driver: use QMP API to watch for VM state
Date: Fri, 26 Jan 2024 18:09:14 +0000
Message-ID: <257535.c1912478235@nixpkgs.nixlore.dev>
In-Reply-To: <257535@nixpkgs.nixlore.dev>
References: <257535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257535#issuecomment-1912478235
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Understandable, I guess you can revert this commit in the meantime but we really need a root cause analysis or more logs on what's going on. I don't have non NixOS systems that can run a VM test so... Unfortunately I cannot reproduce anything you sent so far.

It'd be helpful to have full systems details like OS, presence of sandbox, etc. What nix-info gives you.
