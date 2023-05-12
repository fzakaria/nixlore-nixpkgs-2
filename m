From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_:otter:_NixOS_23.05_=E2=80=94_Zero_Hydra_Failures?=
Date: Fri, 12 May 2023 10:26:59 +0000
Message-ID: <230712.c1545526775@nixpkgs.nixlore.dev>
In-Reply-To: <230712@nixpkgs.nixlore.dev>
References: <230712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230712#issuecomment-1545526775
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, I don't think everyone has enough permissions to add `0.kind: ZHF Fixes` label, so `ZHF: #230712` is probably the only available way to mark pull-requests?

You need to be part of the Nixpkgs Maintainers org team to add labels to (your) PRs.
This isn't specific to the `0.kind: ZHF Fixes` label.

See https://nixos.org/manual/nixpkgs/unstable/#var-meta-maintainers

Add yourself to https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix and wait for the PR to be merged. You should then get an automatic team invite -- accept that :)
