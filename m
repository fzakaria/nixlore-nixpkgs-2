From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] syncthingtray: Fix Nix wrapped path in autostart desktop generation
Date: Sat, 26 Aug 2023 19:27:50 +0000
Message-ID: <251652.c1694486803@nixpkgs.nixlore.dev>
In-Reply-To: <251652@nixpkgs.nixlore.dev>
References: <251652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251652#issuecomment-1694486803
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not 100% sure what you mean. Sure, updating the package is an idea by itself, but what do you mean with

> And use the -DAUTOSTART_EXEC_PATH cmake flag, as in the expression in branch master.

? Because from what I see, this flag is already used in the version of the package on the release channel?
