From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mm-common: 1.0.3 -> 1.0.4
Date: Tue, 15 Feb 2022 11:41:41 +0000
Message-ID: <160052.r882859816@nixpkgs.nixlore.dev>
In-Reply-To: <160052@nixpkgs.nixlore.dev>
References: <160052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160052#pullrequestreview-882859816
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

(https://ftp.gnome.org/pub/GNOME/sources/mm-common/1.0/mm-common-1.0.4.news)

> mm-common 1.0.4 (2022-02-11)
> 
> * Add util/doc_postprocess.py and util/doc_install.py.
>   Generating documentation in modules that use mm-common
>   does not require Perl in Meson builds.
>   (Kjell Ahlstedt)
> 
> Meson build and skeletonmm:
> * Specify 'check' option in run_command().
>   The default value will change in future Meson releases.
>   (Kjell Ahlstedt)
>

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
