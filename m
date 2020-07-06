From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portfolio: 0.46.3 -> 0.46.6
Date: Mon, 06 Jul 2020 14:06:14 +0000
Message-ID: <92174.r443107316@nixpkgs.nixlore.dev>
In-Reply-To: <92174@nixpkgs.nixlore.dev>
References: <92174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92174#pullrequestreview-443107316
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Two small nitpicks:

* The list of maintainers was indented with spaces + `\t` (use spaces only). Besides that, two maintainers are still ok to have on one line.
* In the commit message for packages, use the attribute name (here: `portfolio: ...`).

But since these are really small changes, I have updated the PR myself. Thanks for the update!

Result of `nixpkgs-review pr 92174` [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:
- portfolio

Reviewed-by: danieldk <danieldk@users.noreply.github.com>
