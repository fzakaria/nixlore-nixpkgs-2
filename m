From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] llvmPackages_15: init at `15.0.7`
Date: Sun, 15 Jan 2023 19:26:30 +0000
Message-ID: <194634.c1383231322@nixpkgs.nixlore.dev>
In-Reply-To: <194634@nixpkgs.nixlore.dev>
References: <194634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194634#issuecomment-1383231322
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   * [ ]  `llvm` on `x86_64-darwin`
>   * [ ]  waiting on `llvmPackages_15.*` to build on:
>     * [ ]  `x86_64-darwin`: 3 failing LLVM tests

So I assume it does build on x86_64-darwin with doCheck set to false, as does the other PR and even llvmPackages_14?
