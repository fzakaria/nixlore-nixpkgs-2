From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 245.6 -> 245.7
Date: Tue, 04 Aug 2020 21:11:41 +0000
Message-ID: <94681.c668827386@nixpkgs.nixlore.dev>
In-Reply-To: <94681@nixpkgs.nixlore.dev>
References: <94681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94681#issuecomment-668827386
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~For some reason, the "DynamicUser actually allocates a user" subtest in `nixosTests.systemd` seems to fail - I need to take a closer look.~

Apparently, this failure was on another checkout, not here. Sorry for the noise.
