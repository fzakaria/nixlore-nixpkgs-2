From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxcrypt: prevent build failure on warnings
Date: Sun, 01 May 2022 17:20:08 +0000
Message-ID: <171151.r958613110@nixpkgs.nixlore.dev>
In-Reply-To: <171151@nixpkgs.nixlore.dev>
References: <171151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171151#pullrequestreview-958613110
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works on x86_64-darwin too.

Werror is a major pain point when bumping compiler major versions, thanks for taking care of this.

Reviewed-by: r-burns <r-burns@users.noreply.github.com>
