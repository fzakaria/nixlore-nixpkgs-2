From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update JAX and fix aarch64-darwin build
Date: Sat, 11 Mar 2023 01:53:08 +0000
Message-ID: <219778.c1464774825@nixpkgs.nixlore.dev>
In-Reply-To: <219778@nixpkgs.nixlore.dev>
References: <219778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219778#issuecomment-1464774825
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

snappy is fairly popular, so this actually results in a few hundred rebuilds. I was hoping to run a nixpkgs-review and be done with it, but I actually ran out of disk space on my 200Gb drive. Would someone else be able to nixpkgs-review it? If not, I could create a snappy-only PR targeting staging.
