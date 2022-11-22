From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Revert_"lib/trivial:_fix_'error:_cannot_decode_?= =?utf-8?q?virtual_path_'/nix/sto=E2=80=A6?=
Date: Tue, 22 Nov 2022 17:44:39 +0000
Message-ID: <202370.c1324035834@nixpkgs.nixlore.dev>
In-Reply-To: <202370@nixpkgs.nixlore.dev>
References: <202370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202370#issuecomment-1324035834
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure whether the use of `nixpkgs` as a submodule should count as a blocker - is that a use case that we actually support?

Well, it's a use case that has been working fine for many years. So there's certainly people that uses it. Which means that it should at least be deprecated in some form of graceful way.
