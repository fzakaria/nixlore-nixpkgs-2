From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bats: 1.8.0 -> 1.8.2
Date: Thu, 20 Oct 2022 15:13:47 +0000
Message-ID: <196880.r1149462227@nixpkgs.nixlore.dev>
In-Reply-To: <196880@nixpkgs.nixlore.dev>
References: <196880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196880#pullrequestreview-1149462227
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Confirmed with both nixpkgs-review and by building `resholve.tests`, which also uses bats.

Result of `nixpkgs-review pr 196880` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- bash-preexec
- bats
- packcc

Reviewed-by: abathur <abathur@users.noreply.github.com>
