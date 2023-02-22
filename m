From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudatoolkit: prune broken symlinks in `postFixup`
Date: Wed, 22 Feb 2023 20:45:01 +0000
Message-ID: <217322.c1440773138@nixpkgs.nixlore.dev>
In-Reply-To: <217322@nixpkgs.nixlore.dev>
References: <217322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217322#issuecomment-1440773138
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btw do TF/JAX build against CUDA 11.8 after this change? it would be great if we could finally upgrade our `cudaPackages` alias (separate, future PR)!
