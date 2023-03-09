From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magma: fix for cuda_profiler_api.h for CUDA 11.8+
Date: Thu, 09 Mar 2023 19:07:47 +0000
Message-ID: <219200.c1462622631@nixpkgs.nixlore.dev>
In-Reply-To: <219200@nixpkgs.nixlore.dev>
References: <219200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219200#issuecomment-1462622631
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ###### Failed derivations
> * [x]  magma-2.6.2.drv (derivation hash: qf2fwpagm5g88y6fh9svhjdx1zw1hzy1)
>   
>   * https://gist.github.com/d16722a82e977928eb13783280be8fee
>   * Segmentation fault, happens sometimes on my desktop
>   * Was able to build it without issue when run again

Does nixpkgs-review create these build log posts automatically? Or did you upload the logs and write the comment yourself?  I've always found it annoying to upload the build logs for failing jobs
