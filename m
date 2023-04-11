From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] rustc: reapply re-erased-regions-are-local patch
Date: Tue, 11 Apr 2023 17:47:41 +0000
Message-ID: <225778.c1503837896@nixpkgs.nixlore.dev>
In-Reply-To: <225778@nixpkgs.nixlore.dev>
References: <225778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225778#issuecomment-1503837896
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh, that's around 64k rebuilds :-(  As it looks like just a single package is affected in practice, I'd most likely delay this until the next staging iteration.
