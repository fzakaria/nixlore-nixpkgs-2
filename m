From: "groves" <groves@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rr: enable on aarch64-linux and disable on older x86s and non-linux
Date: Sat, 24 Sep 2022 16:35:15 +0000
Message-ID: <191808.c1257008888@nixpkgs.nixlore.dev>
In-Reply-To: <191808@nixpkgs.nixlore.dev>
References: <191808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191808#issuecomment-1257008888
X-GitHub-Login: groves
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I in fact did natively compiled rr to x86 multiple times in the past in order to reproduce bugs which were specific to x86 and never reproduced on x86-64.

Oh cool! I was just trusting their docs. Added i686-linux back.
