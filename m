From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libhwy: 1.0.4 -> 1.0.5
Date: Mon, 31 Jul 2023 08:32:26 +0000
Message-ID: <244577.c1657914962@nixpkgs.nixlore.dev>
In-Reply-To: <244577@nixpkgs.nixlore.dev>
References: <244577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244577#issuecomment-1657914962
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Filed upstream issue: https://github.com/google/highway/issues/1613 . Will think a bit about possible workaround. Worst case we could hold `1.0.4` back just for `stdenv.isAarch64` as failure looks SVE-specific.
