From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: goxlr-utility
Date: Sat, 19 Aug 2023 14:51:27 +0000
Message-ID: <243701.c1685021824@nixpkgs.nixlore.dev>
In-Reply-To: <243701@nixpkgs.nixlore.dev>
References: <243701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243701#issuecomment-1685021824
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Glad to hear you got it working! :) The nixpkgs-review tool seems nice, hadn't used it myself but for building the PR it seems to do exactly what one would expect. I guess in this case there's a limit what it can do though as the udev rules are being added on the module side and it probably doesn't handle that so some manual work is required :shrug: 

But again, all is good since you did manage to test the build!
