From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] sourcehut: update all component; lots of fixes
Date: Fri, 22 Sep 2023 12:33:02 +0000
Message-ID: <245394.c1731338430@nixpkgs.nixlore.dev>
In-Reply-To: <245394@nixpkgs.nixlore.dev>
References: <245394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245394#issuecomment-1731338430
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that all the fixes I have accumulated keep working after the rebase.

Just a minor thingy: I use `nixpkgs-fmt` to format Nix code for Nixpkgs automatically, and it seems that neither `default.nix` nor `service.nix` follow the formatting standard enforced by the tool. Do you mind trying to reformat those files with the same tool? But this is just optional, don't stress too much about it.
