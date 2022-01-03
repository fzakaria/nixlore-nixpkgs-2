From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] glibc: 2.33-108 -> 2.34-115
Date: Mon, 03 Jan 2022 22:58:08 +0000
Message-ID: <133431.c1004412040@nixpkgs.nixlore.dev>
In-Reply-To: <133431@nixpkgs.nixlore.dev>
References: <133431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133431#issuecomment-1004412040
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased onto staging, dropped a few obsolete fixes & fixed the openssh issue in https://github.com/NixOS/nixpkgs/pull/133431/commits/591ba876dbfd68bb6f3995862dc9b960332a8700.

This isn't the only commit I consider worth reviewing, so I'll add the "weird" ones to the OP for reviewers.

Also started a new eval on Hydra.
