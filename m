From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unibilium, libtermkey: fix cross-compilation
Date: Mon, 23 May 2022 22:42:00 +0000
Message-ID: <174060.c1135206462@nixpkgs.nixlore.dev>
In-Reply-To: <174060@nixpkgs.nixlore.dev>
References: <174060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174060#issuecomment-1135206462
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when fixing cross-compilation (or doing anything) please enable strictDeps
you can use [diffing](https://github.com/Artturin/diffing) to verify the output
