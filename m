From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lisp-modules-new: bring over changes from recent nix-cl
Date: Sat, 01 Oct 2022 19:02:50 +0000
Message-ID: <193754.c1264453608@nixpkgs.nixlore.dev>
In-Reply-To: <193754@nixpkgs.nixlore.dev>
References: <193754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193754#issuecomment-1264453608
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/eval/1782855?filter=lispPackages_new.&compare=1782832&full=#tabs-still-fail

Here is a list of them. But I dont think it is that bad. Looking through some of them, I see a lot require native libraries, which means they will need to get some overrides.
