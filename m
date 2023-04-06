From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix pkgsMusl
Date: Thu, 06 Apr 2023 06:47:48 +0000
Message-ID: <224947.r1374160855@nixpkgs.nixlore.dev>
In-Reply-To: <224947@nixpkgs.nixlore.dev>
References: <224947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224947#pullrequestreview-1374160855
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Yeah, wrong `libstdc++` sounds problematic. `static-libstdc++` should be fine as a short-term workaround.

Reviewed-by: trofi <trofi@users.noreply.github.com>
