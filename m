From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for building auditable rust binaries with cargo-auditable
Date: Mon, 05 Dec 2022 02:20:50 +0000
Message-ID: <200563.c1336643669@nixpkgs.nixlore.dev>
In-Reply-To: <200563@nixpkgs.nixlore.dev>
References: <200563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200563#issuecomment-1336643669
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to implement this, but even with `dontStrip = false` and `dontFixup = false`, I still wasn't able to get `rust-audit-info` to find any data
