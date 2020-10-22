From: "nova-nowiz" <nova-nowiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Added out-of-date package reports to github templates
Date: Thu, 22 Oct 2020 18:42:57 +0000
Message-ID: <100482.rc510379480@nixpkgs.nixlore.dev>
In-Reply-To: <100482.rc509195866@nixpkgs.nixlore.dev>
References: <100482@nixpkgs.nixlore.dev> <100482.rc509195866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100482#discussion_r510379480
X-GitHub-Login: nova-nowiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/out_of_date_package_report.md b/.github/ISSUE_TEMPLATE/out_of_date_package_report.md
> @@ -0,0 +1,48 @@
> [...]
> +
> +
> +
> +<!--
> +You can use the "Go to file" functionality on github to find the package
> +Then you can go to the history for this package
> +Find the latest "package_name: old_version -> new_version" commit
> +The "new_version" is the the current version of the package

I just checked and yes, the current version of the pharo-launcher is 2.2.
It's not written in a date format unfortunately
