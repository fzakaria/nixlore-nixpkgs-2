From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang++ should not statically link with the standard C++ library by default
Date: Wed, 28 Sep 2022 16:09:26 +0000
Message-ID: <192665.c1261136190@nixpkgs.nixlore.dev>
In-Reply-To: <192665@nixpkgs.nixlore.dev>
References: <192665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192665#issuecomment-1261136190
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this should do the trick: https://github.com/NixOS/nixpkgs/pull/193355. I am a little worried about cross compilation, but will check that out.

I need to build it locally, so should know by the end of the day
