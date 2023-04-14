From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feh: fix cross
Date: Fri, 14 Apr 2023 03:25:25 +0000
Message-ID: <226081.r1384544730@nixpkgs.nixlore.dev>
In-Reply-To: <226081@nixpkgs.nixlore.dev>
References: <226081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226081#pullrequestreview-1384544730
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

with 225360 cherry-picked it does fix the pkgsCross.aarch64 build, and in the meantime it doesn't disrupt the x86_64 build so the ordering shouldn't matter 👍️
