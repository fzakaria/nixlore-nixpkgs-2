From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-mpv-shim: fix requirements
Date: Wed, 09 Aug 2023 15:40:51 +0000
Message-ID: <247691.r1569934869@nixpkgs.nixlore.dev>
In-Reply-To: <247691@nixpkgs.nixlore.dev>
References: <247691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247691#pullrequestreview-1569934869
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I can confirm that it fixes the build.

Tested by running the program, works like a charm.

Question: is there an issue upstream? Because upstream is going to stumble upon that issue.

---

Result of `nixpkgs-review pr 247691` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- jellyfin-mpv-shim
- jellyfin-mpv-shim.dist

Reviewed-by: minijackson <minijackson@users.noreply.github.com>
