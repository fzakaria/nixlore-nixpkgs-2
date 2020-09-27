From: "yihuang" <yihuang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoPackage: support go modules
Date: Sun, 27 Sep 2020 01:54:10 +0000
Message-ID: <98903.c699572298@nixpkgs.nixlore.dev>
In-Reply-To: <98903@nixpkgs.nixlore.dev>
References: <98903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98903#issuecomment-699572298
X-GitHub-Login: yihuang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gist.github.com/yihuang/7e9e3cfb5ab3f126f077c1e5b66002ad
the test case that don't work before but works now.
- support multiple major versions of same module
- support different minor versions of different modules in same repo
