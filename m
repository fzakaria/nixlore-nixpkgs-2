From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin: remove from nixpkgs
Date: Tue, 01 Sep 2020 00:34:57 +0000
Message-ID: <96610.c684120993@nixpkgs.nixlore.dev>
In-Reply-To: <96610@nixpkgs.nixlore.dev>
References: <96610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96610#issuecomment-684120993
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah. This shouldn't have been merged without using
> 
>     * mkRemovedOptionModule
> 
>     * a throw
> 
>     * a release note with the motivation

Done in PR https://github.com/NixOS/nixpkgs/pull/96879.
