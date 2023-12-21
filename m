From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Thu, 21 Dec 2023 21:59:10 +0000
Message-ID: <251687.c1866982116@nixpkgs.nixlore.dev>
In-Reply-To: <251687@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#issuecomment-1866982116
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You may want to have a look to see what else you'd like to backport: [michaelshmitty/cryptpad-flake@main/module.nix](https://github.com/michaelshmitty/cryptpad-flake/blob/main/module.nix?rgh-link-date=2023-12-21T20%3A50%3A16Z)

Ugh, indentation is different so it's not easy to compare and pick either...
Did you use a tool for formatting? iirc there's still no agreement on nix formatting rule so stuff like nixfmt / nixpkgs-fmt aren't standard, but I guess I ought to give them a try..

For the rest I'll check if the patch is still needed & cleanup a bit over the weekend, you've both been working too fast for me. Thanks for picking up the slack :)
