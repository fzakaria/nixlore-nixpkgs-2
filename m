From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] glibc: 2.37-39 -> 2.38-23
Date: Sun, 20 Aug 2023 08:40:20 +0000
Message-ID: <247401.c1685226135@nixpkgs.nixlore.dev>
In-Reply-To: <247401@nixpkgs.nixlore.dev>
References: <247401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247401#issuecomment-1685226135
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat thanks! Incidentally I started fixing up a bit of stuff yesterday as well and rebased once again, but got distracted while looking at rapidjson ;-) . Anyways, checked that your commit is still fine with the newly rebased state and force-pushed.

Shall we await another Hydra evaluation with x86_64-linux only or already build for aarch64-linux already? (Haven't started an eval so far).
