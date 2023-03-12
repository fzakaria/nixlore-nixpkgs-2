From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Pipewire 0.3.67 + big module cleanup
Date: Sun, 12 Mar 2023 14:05:09 +0000
Message-ID: <220332.r1336030418@nixpkgs.nixlore.dev>
In-Reply-To: <220332@nixpkgs.nixlore.dev>
References: <220332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220332#pullrequestreview-1336030418
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

You would be wrong! I'm affected by a bug that's supposedly fixed in 0.3.67 and I'm testing this as we speak but the bug is hard to repro.

The NixOS changes LGTM. I can't really test pipewire itself much due to the amount of rebuilds but building the services up manually works just fine via pipewire-pulse and mpv.

Reviewed-by: Atemu <Atemu@users.noreply.github.com>
