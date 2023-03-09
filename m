From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update JAX and fix aarch64-darwin build
Date: Thu, 09 Mar 2023 18:33:21 +0000
Message-ID: <219778.c1462573557@nixpkgs.nixlore.dev>
In-Reply-To: <219778@nixpkgs.nixlore.dev>
References: <219778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219778#issuecomment-1462573557
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR should be ready to go now. The JAX team was kind enough to hook us up with a new snappy release in order to fix the build (s/o @hawkinsp! 🚀)

I've tested that jaxlib builds with and without CUDA support. I'm running a nixpkgs-review now...
