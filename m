From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] open62541: 1.3.5 -> 1.3.6
Date: Fri, 09 Jun 2023 18:18:22 +0000
Message-ID: <236897.r1472854197@nixpkgs.nixlore.dev>
In-Reply-To: <236897@nixpkgs.nixlore.dev>
References: <236897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236897#pullrequestreview-1472854197
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is a patch release which contains several fixes, e.g. for memleaks, and therefore qualifies for backporting.

Result of `nixpkgs-review pr 236897` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- open62541

Reviewed-by: panicgh <panicgh@users.noreply.github.com>
