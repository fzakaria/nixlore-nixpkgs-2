From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixman: 0.38.4 -> 0.42.2
Date: Tue, 08 Nov 2022 07:15:00 +0000
Message-ID: <199675.c1306737470@nixpkgs.nixlore.dev>
In-Reply-To: <199675@nixpkgs.nixlore.dev>
References: <199675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199675#issuecomment-1306737470
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I expect the aarch64 assembly needs GNU instead of LLVM: https://gitlab.freedesktop.org/pixman/pixman/-/issues/46#note_1436787
