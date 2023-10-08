From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: run activation inside systemd-run
Date: Sun, 08 Oct 2023 15:36:40 +0000
Message-ID: <258571.c1752087054@nixpkgs.nixlore.dev>
In-Reply-To: <258571@nixpkgs.nixlore.dev>
References: <258571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258571#issuecomment-1752087054
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [comparison](https://hydra.nixos.org/eval/1800094?compare=1800086)

None of the _newly failed_ seem to use configuration switching, so those all seem to be flaky tests.
