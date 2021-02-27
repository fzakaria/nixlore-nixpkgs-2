From: "oppiliappan" <oppiliappan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openjdk15: broken build
Date: Sat, 27 Feb 2021 06:59:02 +0000
Message-ID: <114495.c787017534@nixpkgs.nixlore.dev>
In-Reply-To: <114495@nixpkgs.nixlore.dev>
References: <114495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114495#issuecomment-787017534
X-GitHub-Login: oppiliappan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Facing the same issue with `androidenv`, is there a temporary workaround? Can I override `openjdk`'s version somehow?

The issue occurs when I try to build with `ndk-bundle` support, which tries to build `openjdk-15`.
