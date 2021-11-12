From: "J4NV5" <J4NV5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] nixos/sourcehut: updates, fixes, hardening
Date: Fri, 12 Nov 2021 01:37:11 +0000
Message-ID: <133984.c966748352@nixpkgs.nixlore.dev>
In-Reply-To: <133984@nixpkgs.nixlore.dev>
References: <133984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133984#issuecomment-966748352
X-GitHub-Login: J4NV5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ju1m I started with the previous installation state before this pull request with already existing users and repos, with a `system.stateVersion = 20.09` 
Is there no upgrade path from the old install to get this working?  I basically followed the above example with the same services i used before; there were a few small additions like todo/paste having oauth credentials that I didn't have before.

I rebased your commits on top of nixos-unstable.
