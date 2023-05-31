From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: introduce `virtualisation.directBoot`
Date: Wed, 31 May 2023 12:41:47 +0000
Message-ID: <234034.c1570162585@nixpkgs.nixlore.dev>
In-Reply-To: <234034@nixpkgs.nixlore.dev>
References: <234034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234034#issuecomment-1570162585
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The evaluation finished and I do not see regressions in it, unfortunately, it's not possible to compare to a trunk-combined: https://hydra.nixos.org/eval/1795532?compare=trunk-combined&full=0 as the jobs are named differently.

You could create a baseline eval for that, see https://nixos.org/manual/nixos/unstable/index.html#sec-test-the-test-framework
