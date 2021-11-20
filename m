From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] retroArchCores: remove, retroarchFull: init, retroarch: use fixed paths on "libretro_info_path"
Date: Sat, 20 Nov 2021 00:31:18 +0000
Message-ID: <146714.c974556811@nixpkgs.nixlore.dev>
In-Reply-To: <146714@nixpkgs.nixlore.dev>
References: <146714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146714#issuecomment-974556811
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CC @aanderse.

BTW, this doesn't invalidate the need of `programs.retroarch` module. It is basically just a clean-up because I think `retroArchCores` is strange as a mechanism to add cores to packages.
