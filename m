From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 253.3 -> 253.5
Date: Fri, 02 Jun 2023 18:22:14 +0000
Message-ID: <229610.c1574139423@nixpkgs.nixlore.dev>
In-Reply-To: <229610@nixpkgs.nixlore.dev>
References: <229610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229610#issuecomment-1574139423
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the "install system-boot bricks my `Virtualisation.framework`" on staging so isn't introduced in this PR.  Which is somewhat assuring but also disturbing

Edit: Problem was unrelated to this PR completely. And is being addressed in the `staging-next` cycle.
