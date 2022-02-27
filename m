From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unpack-bootstrap-tools.sh: use patchelf to undo nuke-refs and nothing else
Date: Sun, 27 Feb 2022 12:08:33 +0000
Message-ID: <161925.c1053535288@nixpkgs.nixlore.dev>
In-Reply-To: <161925@nixpkgs.nixlore.dev>
References: <161925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161925#issuecomment-1053535288
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The CI checks may false-fail due to the sheer amount of stuff being rebuilt leading to a timeout. That happened for my patchelf submission.

Yep: Basic evaluation checks / tests (pull_request) Cancelled after 360m — tests
