From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flameshot: Include patch to fix wayland/sway scale-issue
Date: Fri, 16 Jun 2023 11:52:17 +0000
Message-ID: <237987.r1483320480@nixpkgs.nixlore.dev>
In-Reply-To: <237987@nixpkgs.nixlore.dev>
References: <237987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237987#pullrequestreview-1483320480
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> Fix scaling issue should be included in one of the next releases

Why? The [flameshot PR](https://github.com/flameshot-org/flameshot/pull/3166) seems not merged yet.

Anyway, the patch itself works for me on sway with fractional scale.

---
Result of `nixpkgs-review pr 237987` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- flameshot

Reviewed-by: oxalica <oxalica@users.noreply.github.com>
