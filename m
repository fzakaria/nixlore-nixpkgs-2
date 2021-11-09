From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chickenPackages_5.chicken: fix cross-compilation
Date: Tue, 09 Nov 2021 14:18:16 +0000
Message-ID: <145194.c964193060@nixpkgs.nixlore.dev>
In-Reply-To: <145194@nixpkgs.nixlore.dev>
References: <145194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145194#issuecomment-964193060
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

chickenPackages.egg2nix fails with `> /nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: cannot find crti.o: No such file or directory`
