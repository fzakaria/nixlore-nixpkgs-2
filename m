From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verible: 0.0-2172-g238b6df60 -> 0.0-2472-ga80124e1
Date: Fri, 21 Oct 2022 11:56:52 +0000
Message-ID: <197054.c1286860984@nixpkgs.nixlore.dev>
In-Reply-To: <197054@nixpkgs.nixlore.dev>
References: <197054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197054#issuecomment-1286860984
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like for aarch64-linux, we get a [different output derivation](https://logs.nix.ci/?key=nixos/nixpkgs.197054&attempt_id=245336f7-8a3a-4950-9f80-f0bb291ad07e). It that due to a different java version being pulled ? Maybe @ylecornec can make sense of it.
