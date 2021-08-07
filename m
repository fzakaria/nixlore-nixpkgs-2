From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] element-desktop: build native modules
Date: Sat, 07 Aug 2021 02:18:33 +0000
Message-ID: <132633.c894591692@nixpkgs.nixlore.dev>
In-Reply-To: <132633@nixpkgs.nixlore.dev>
References: <132633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132633#issuecomment-894591692
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 it seems like that commit isn't in this backport's branch, so that's probably the cause. ~~if @benneti says it's working for them using `nixpkgs-review` then i think we're all good.~~ EDIT: i missed the sqlcipher error
