From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: adding labels doesn't require commit rights
Date: Sat, 11 Jul 2020 20:51:54 +0000
Message-ID: <92941.rc453233814@nixpkgs.nixlore.dev>
In-Reply-To: <92941.rc453211349@nixpkgs.nixlore.dev>
References: <92941@nixpkgs.nixlore.dev> <92941.rc453211349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92941#discussion_r453233814
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/reviewing-contributions.xml b/doc/contributing/reviewing-contributions.xml
> @@ -49,7 +49,7 @@
>    <itemizedlist>
>     <listitem>
>      <para>
> -     Add labels to the pull request. (Requires commit rights)
> +     Add labels to the pull request. (Requires maintainer rights)

Why not both? That way, we can keep a high level user facing explanation ("NixOS org terminology"), and make it clear to people who know about GitHub rights _exactly_ what's going on. :smiley:
