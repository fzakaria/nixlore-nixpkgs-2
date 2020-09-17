From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencl-info: fix build
Date: Thu, 17 Sep 2020 08:26:57 +0000
Message-ID: <98054.c694080808@nixpkgs.nixlore.dev>
In-Reply-To: <98054@nixpkgs.nixlore.dev>
References: <98054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98054#issuecomment-694080808
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `opencl-info` is unmaintained, we could also consider dropping it. We also have `clinfo`, which provides similar functionality and is maintained:

https://github.com/Oblomov/clinfo
