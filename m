From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Issue template improvements
Date: Tue, 27 Dec 2022 12:13:25 +0000
Message-ID: <204460.rc1057644060@nixpkgs.nixlore.dev>
In-Reply-To: <204460.rc1042795879@nixpkgs.nixlore.dev>
References: <204460@nixpkgs.nixlore.dev> <204460.rc1042795879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204460#discussion_r1057644060
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/out_of_date_package_report.md b/.github/ISSUE_TEMPLATE/out_of_date_package_report.md
> @@ -1,45 +1,39 @@
> [...]
> 
> +##### Package details
> 
> -###### Checklist
> -
> -
> -
> +- Package name:

I'm in favor of removing redundancy, however I think the title should only contain redundant information by design.
