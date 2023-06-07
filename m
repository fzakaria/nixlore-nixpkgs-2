From: "garaiza-93" <garaiza-93@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steamtinkerlaunch: Missing `xxd` dependency and write protections
Date: Wed, 07 Jun 2023 19:13:25 +0000
Message-ID: <226086.c1581370632@nixpkgs.nixlore.dev>
In-Reply-To: <226086@nixpkgs.nixlore.dev>
References: <226086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226086#issuecomment-1581370632
X-GitHub-Login: garaiza-93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jakehamilton thanks for these notes! https://gist.github.com/jakehamilton/632edeb9d170a2aedc9984a0363523d3

@urandom2, do you think that `makeWrapper` could be the reason why the dependencies aren't being found, despite them being in PATH?
