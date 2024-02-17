From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.vllm: init at 0.3.1
Date: Sat, 17 Feb 2024 12:06:38 +0000
Message-ID: <250927.c1950001829@nixpkgs.nixlore.dev>
In-Reply-To: <250927@nixpkgs.nixlore.dev>
References: <250927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250927#issuecomment-1950001829
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CertainLach @Tungsten842 I've updated to 0.3.1 and I've included some rocm fixes contributed by @CertainLach . I didn't include the GPU_ARCH thing because I couldn't find it anywhere in the setup.py
If anyone has time to test, I'd be happy to take this off of draft mode.
