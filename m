From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Introduce `dockerTools.buildNixShellImage`
Date: Wed, 23 Nov 2022 14:13:17 +0000
Message-ID: <172736.c1325133108@nixpkgs.nixlore.dev>
In-Reply-To: <172736@nixpkgs.nixlore.dev>
References: <172736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172736#issuecomment-1325133108
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell` itself is an unsolvable problem because of conflicting requirements, infecting this PR equally.

Nonetheless, people get use out of it, so until we have something better, this gets a pragmatic +1 from me.
