From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add instructions to remove a package
Date: Tue, 20 Apr 2021 20:24:27 +0000
Message-ID: <116475.rc617007881@nixpkgs.nixlore.dev>
In-Reply-To: <116475.rc615517764@nixpkgs.nixlore.dev>
References: <116475@nixpkgs.nixlore.dev> <116475.rc615517764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116475#discussion_r617007881
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/submitting-changes.chapter.md b/doc/contributing/submitting-changes.chapter.md
> @@ -82,6 +82,52 @@ If a security fix applies to both master and a stable release then, similar to r
> [...]
> +    jbidwatcher: remove
> +
> +    project was discontinued in march 2021. the program does not work anymore because ebay changed the login.
> +
> +    https://web.archive.org/web/20210315205723/http://www.jbidwatcher.com/
> +    ```
> +
> +1. Push changes to your GitHub fork with `git push`

this would make it harder to select and copy
with the command on the right, you can just select from right
