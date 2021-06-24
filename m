From: "shpinog" <shpinog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Microsoft Edge Dev
Date: Thu, 24 Jun 2021 22:23:58 +0000
Message-ID: <101223.c867992575@nixpkgs.nixlore.dev>
In-Reply-To: <101223@nixpkgs.nixlore.dev>
References: <101223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101223#issuecomment-867992575
X-GitHub-Login: shpinog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In the latest version `93.0.910.5`, it says missing a shared library `libxshmfence.so.1`.
> After providing the correspond package `xlibs.libxshmfence`, it crash and here is log:
> 
> ```
> [0613/122436.368641:ERROR:process_memory_range.cc(75)] read out of range
> fish: Job 1, 'microsoft-edge-dev' terminated by signal SIGTRAP (Trace or breakpoint trap)
> ```

I have been trying to run it for several versions, the result is about the same. It would be great if someone could.
