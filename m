From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_16: init at 1.16
Date: Fri, 29 Jan 2021 00:21:05 +0000
Message-ID: <107937.c769485471@nixpkgs.nixlore.dev>
In-Reply-To: <107937@nixpkgs.nixlore.dev>
References: <107937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107937#issuecomment-769485471
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to `1.16rc1` and applied two treewide changes to match `go_1_*` on master:
- `pkgconfig` -> `pkg-config`
- `stdenv.lib` -> `lib`
