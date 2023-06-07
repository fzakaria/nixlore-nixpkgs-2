From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steamtinkerlaunch: Missing `xxd` dependency and write protections
Date: Wed, 07 Jun 2023 02:16:33 +0000
Message-ID: <226086.c1579764451@nixpkgs.nixlore.dev>
In-Reply-To: <226086@nixpkgs.nixlore.dev>
References: <226086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226086#issuecomment-1579764451
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> btw @urandom2, is the message about `xxd` a red herring? I noticed that it's in the derivation.

need to spend some time to read through the source to be sure, but that is my gut; xxd is definitely in `$PATH`
