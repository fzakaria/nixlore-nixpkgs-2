From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meson: 0.64.1 -> 1.0.0
Date: Tue, 31 Jan 2023 18:56:21 +0000
Message-ID: <211864.c1410904869@nixpkgs.nixlore.dev>
In-Reply-To: <211864@nixpkgs.nixlore.dev>
References: <211864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211864#issuecomment-1410904869
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to locally revert 022c01aa39f1df76eab961967ce48bdcbfe16684 while testing on `aarch64-darwin`, but am not on a clean branch. Just a heads up that this quite possibly broke darwin.
