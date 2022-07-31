From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add curl as dependency to wasm-pack on all systems
Date: Sun, 31 Jul 2022 12:07:53 +0000
Message-ID: <181907.c1200411957@nixpkgs.nixlore.dev>
In-Reply-To: <181907@nixpkgs.nixlore.dev>
References: <181907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181907#issuecomment-1200411957
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this is only needed for `background_check_for_updates`, can't we disable that feature somehow? It does not seem particularly desirable to me.
