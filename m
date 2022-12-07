From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Issue template improvements
Date: Wed, 07 Dec 2022 23:52:44 +0000
Message-ID: <204460.rc1042790964@nixpkgs.nixlore.dev>
In-Reply-To: <204460.patch.483c606a948e@nixpkgs.nixlore.dev>
References: <204460@nixpkgs.nixlore.dev> <204460.patch.483c606a948e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204460#discussion_r1042790964
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/out_of_date_package_report.md b/.github/ISSUE_TEMPLATE/out_of_date_package_report.md
> @@ -1,45 +1,39 @@
> [...]
> -
> +- Package name:
> 
> -- [ ] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)
> +- Current version:
> +- Desired version:
> +
> +

I think most people who come up with package requests won't know what backporting means. Please add a link to a document that describes what the term is about.
