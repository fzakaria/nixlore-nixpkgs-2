From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: 9.3p1 -> 9.3p2
Date: Thu, 20 Jul 2023 09:03:05 +0000
Message-ID: <244402.r1538799136@nixpkgs.nixlore.dev>
In-Reply-To: <244402@nixpkgs.nixlore.dev>
References: <244402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244402#pullrequestreview-1538799136
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It might be worthwhile to mention that CVE-2023-38408 is a remote code execution issue, so distributing the fixed version of OpenSSH is kinda urgent.

Reviewed-by: peti <peti@users.noreply.github.com>
