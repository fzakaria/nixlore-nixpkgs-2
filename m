From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tootle: add platforms.linux to meta.platforms
Date: Mon, 03 Oct 2022 09:54:10 +0000
Message-ID: <194135.c1265203018@nixpkgs.nixlore.dev>
In-Reply-To: <194135@nixpkgs.nixlore.dev>
References: <194135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194135#issuecomment-1265203018
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi! The change looks okay, just want to ask do you use this package

No, I don't use this package. This package has long been in my `environment.systemPackages`, and I noticed the build caches didn't include, but upon further thought, I don't even use this package!

I'll close this PR. I suppose the removal of `tootle`.
