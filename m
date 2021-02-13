From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magma: fix CUDA 11 build
Date: Sat, 13 Feb 2021 11:10:31 +0000
Message-ID: <112636.c778601149@nixpkgs.nixlore.dev>
In-Reply-To: <112636@nixpkgs.nixlore.dev>
References: <112636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112636#issuecomment-778601149
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tbenst any objections against merging this?

`magma` is only used by PyTorch. I have tested PyTorch builds and there seem to be no regressions.
