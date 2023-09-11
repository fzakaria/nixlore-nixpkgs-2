From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.cython_3: 3.0.0 -> 3.0.2
Date: Mon, 11 Sep 2023 07:16:39 +0000
Message-ID: <252051.c1713304257@nixpkgs.nixlore.dev>
In-Reply-To: <252051@nixpkgs.nixlore.dev>
References: <252051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252051#issuecomment-1713304257
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python3Packages.rapidfuzz` breaks due to requiring `Cython==3.0.0`.  I have no idea why it's so strict.  maintainer: @dotlambda  /cc #253854
