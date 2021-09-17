From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dokuwiki: add caddy webserver support
Date: Fri, 17 Sep 2021 13:57:56 +0000
Message-ID: <132551.c921818569@nixpkgs.nixlore.dev>
In-Reply-To: <132551@nixpkgs.nixlore.dev>
References: <132551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132551#issuecomment-921818569
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The diff looks fine.
> Was there some formatting changes included in there ? Perhaps you have an automated formatter ? Or were the formatting changes just the result of the refactoring. That one commit is a little intense.
> Just want to confirm.

I used the concept and module template from the Wordpress PR here https://github.com/NixOS/nixpkgs/pull/84446
It already supported multiple web servers, so I adapted it
