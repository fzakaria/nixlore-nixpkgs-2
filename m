From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tensorflow: 2.10.0 -> 2.10.1, tensorflow-bin: 2.9.1 -> 2.9.3
Date: Sat, 26 Nov 2022 19:37:27 +0000
Message-ID: <201997.c1328102584@nixpkgs.nixlore.dev>
In-Reply-To: <201997@nixpkgs.nixlore.dev>
References: <201997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201997#issuecomment-1328102584
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ...but I'll allow pushing to this PR in case you want to contribute any fix you come up with.

Thanks, I will. However, it is still building. Currently it is at:
`[25,683 / 26,217] Compiling tensorflow/core/kernels/reduction_ops_mean.cc [for host]; 12s processwrapper-sandbox`.

 It takes insanely long.
