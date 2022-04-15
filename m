From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixed `dm-haiku` and `flax` builds
Date: Fri, 15 Apr 2022 06:56:29 +0000
Message-ID: <168545.c1099902563@nixpkgs.nixlore.dev>
In-Reply-To: <168545@nixpkgs.nixlore.dev>
References: <168545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168545#issuecomment-1099902563
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I believe it was still (or newly?) broken sometime after that change and before `bazel` update.

Leaving the link to the bug you've created @ upstream here as I believe it's unrelated to `bazel` 
 update for `jaxlib` and is a separate issue: https://github.com/deepmind/dm-haiku/issues/373
