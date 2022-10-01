From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove leaps
Date: Sat, 01 Oct 2022 09:22:54 +0000
Message-ID: <193713.c1264304546@nixpkgs.nixlore.dev>
In-Reply-To: <193713@nixpkgs.nixlore.dev>
References: <193713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193713#issuecomment-1264304546
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to update leaps to the latest version 0.9.1 (with `buildGoModule`). There are some vendoring problems on macOS. So maybe we could remove it if it is not actively maintained.
