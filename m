From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matplotlib: add numpy to nativeBuildInputs to fix cross compilation
Date: Mon, 12 Jun 2023 12:47:54 +0000
Message-ID: <237334.r1474848823@nixpkgs.nixlore.dev>
In-Reply-To: <237334@nixpkgs.nixlore.dev>
References: <237334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237334#pullrequestreview-1474848823
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I can confirm it fixes the build, I tested with `pkgsCross.aarch64-multiplatform` from x86_64.

Reviewed-by: rnhmjoj <rnhmjoj@users.noreply.github.com>
