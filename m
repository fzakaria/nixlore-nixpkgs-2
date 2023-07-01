From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] doc: dedocbookify nixpkgs manual
Date: Sat, 01 Jul 2023 18:28:51 +0000
Message-ID: <239636.rc1248919503@nixpkgs.nixlore.dev>
In-Reply-To: <239636.rc1248896912@nixpkgs.nixlore.dev>
References: <239636@nixpkgs.nixlore.dev> <239636.rc1248896912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239636#discussion_r1248919503
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/packages/dlib.section.md b/doc/builders/packages/dlib.section.md
> @@ -1,6 +1,6 @@
>  # DLib {#dlib}
>  
> -[DLib](http://dlib.net/) is a modern, C++-based toolkit which provides several machine learning algorithms.
> +[DLib](http://dlib.net/) is a modern, C++\-based toolkit which provides several machine learning algorithms.

the option to disable `replacements` is there, but it does make typography nicer in more places than it requires escapings.
