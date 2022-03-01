From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsMacport: get rid of stdenv override, fix aarch64-darwin build
Date: Tue, 01 Mar 2022 10:18:32 +0000
Message-ID: <138424.c1055267097@nixpkgs.nixlore.dev>
In-Reply-To: <138424@nixpkgs.nixlore.dev>
References: <138424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138424#issuecomment-1055267097
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: https://github.com/NixOS/nixpkgs/pull/155360. I'm trying to integrate your patch and got it working but both patches still crash on startup.

It's inconsistent, so perhaps, just by chance, the time you ran it via `open` worked.
