From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Encourage :+1:'s for prioritisation
Date: Fri, 02 Dec 2022 03:43:50 +0000
Message-ID: <203969.rc1037760172@nixpkgs.nixlore.dev>
In-Reply-To: <203969.patch.7ae0729ae515@nixpkgs.nixlore.dev>
References: <203969@nixpkgs.nixlore.dev> <203969.patch.7ae0729ae515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203969#discussion_r1037760172
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/bug_report.md b/.github/ISSUE_TEMPLATE/bug_report.md
> @@ -38,3 +38,7 @@ Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
>  [user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
>  output here
>  ```
> +
> +### Priorities
> +
> +Add :+1: to [issues you find important](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc).

@SuperSandro2000 is this what you have in mind?

```suggestion
Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc
```
