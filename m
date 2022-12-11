From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc/lib-functions: remove warnings, add `versions`, `cli`
Date: Sun, 11 Dec 2022 16:48:40 +0000
Message-ID: <205643.rc1045264106@nixpkgs.nixlore.dev>
In-Reply-To: <205643.rc1045263949@nixpkgs.nixlore.dev>
References: <205643@nixpkgs.nixlore.dev> <205643.rc1045263949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205643#discussion_r1045264106
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/doc-support/lib-function-docs.nix b/doc/doc-support/lib-function-docs.nix
> @@ -1,12 +1,10 @@
> -# Generates the documentation for library functons via nixdoc. To add
> -# another library function file to this list, the include list in the
> -# file `doc/functions/library.xml` must also be updated.

I moved the comment along with the list, in `doc/doc-support/default.nix`. But yes that would be nice.
