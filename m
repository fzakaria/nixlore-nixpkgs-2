From: "maxammann" <maxammann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keyd: 2.4.2 -> 2.4.3
Date: Mon, 13 Nov 2023 20:50:22 +0000
Message-ID: <245327.r1728256732@nixpkgs.nixlore.dev>
In-Reply-To: <245327@nixpkgs.nixlore.dev>
References: <245327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245327#pullrequestreview-1728256732
X-GitHub-Login: maxammann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me. Can we merge this?

`keyd` on 2.4.2 has a bug where it takes up 100% of the CPU. I believe this is fixed in the newer version.

Reviewed-by: maxammann <maxammann@users.noreply.github.com>
