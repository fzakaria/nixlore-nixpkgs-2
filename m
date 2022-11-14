From: "48cf" <48cf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] limine: init at 4.20230120.0
Date: Mon, 14 Nov 2022 15:22:12 +0000
Message-ID: <194841.c1313924416@nixpkgs.nixlore.dev>
In-Reply-To: <194841@nixpkgs.nixlore.dev>
References: <194841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194841#issuecomment-1313924416
X-GitHub-Login: 48cf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For a component as important as a bootloader I would like to see a NixOS test, since I won't test this on any production machine I have. See the ones for grub and system-boot.

Done. I'm not sure what tests there should be so for now I only added a "Machine boots correctly" which passes locally.
