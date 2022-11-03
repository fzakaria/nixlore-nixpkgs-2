From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verible: 0.0-2172-g238b6df60 -> 0.0-2472-ga80124e1
Date: Thu, 03 Nov 2022 23:16:55 +0000
Message-ID: <197054.c1302780594@nixpkgs.nixlore.dev>
In-Reply-To: <197054@nixpkgs.nixlore.dev>
References: <197054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197054#issuecomment-1302780594
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason, c++ [does not](https://logs.nix.ci/?key=nixos/nixpkgs.197054&attempt_id=f7a5ef87-193a-4389-8665-c21a66128a8f) seem to compile (temporary issue?) with bazel on Darwin. Disabling for now.
