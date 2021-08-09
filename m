From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smartmontools: drop mailutils dependency by default
Date: Mon, 09 Aug 2021 03:05:38 +0000
Message-ID: <113303.c894921569@nixpkgs.nixlore.dev>
In-Reply-To: <113303@nixpkgs.nixlore.dev>
References: <113303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113303#issuecomment-894921569
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't find the PR anymore, but I was running into the same problem and I remember marsam made a PR that fixed it.
If you have time, would you mind testing again ?
I think this can be closed.

it's all blurry now, but I think he made the mailutils dependency only depend on the problematic crate for linux.
