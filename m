From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.05] qemu: 8.0.4 -> 8.0.5
Date: Mon, 25 Sep 2023 06:32:42 +0000
Message-ID: <256659.c1733003939@nixpkgs.nixlore.dev>
In-Reply-To: <256659@nixpkgs.nixlore.dev>
References: <256659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256659#issuecomment-1733003939
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There shouldn't be test failures on x86_64, but I can't reproduce locally…

Let's try again.

@OfBorg build qemu.tests
