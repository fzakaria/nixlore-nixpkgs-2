From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] persistent-cache-cpp: init at 1.0.5
Date: Mon, 27 Nov 2023 13:10:01 +0000
Message-ID: <259393.r1750385747@nixpkgs.nixlore.dev>
In-Reply-To: <259393@nixpkgs.nixlore.dev>
References: <259393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259393#pullrequestreview-1750385747
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 259393` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- persistent-cache-cpp

The build seems to produce a `.a` file for static compilation, and not a dynamic `.so`. Is this expected?

Reviewed-by: pbsds <pbsds@users.noreply.github.com>
