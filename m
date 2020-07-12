From: "philandstuff" <philandstuff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: adding labels doesn't require commit rights
Date: Sun, 12 Jul 2020 05:48:38 +0000
Message-ID: <92941.rc453271305@nixpkgs.nixlore.dev>
In-Reply-To: <92941.rc453211349@nixpkgs.nixlore.dev>
References: <92941@nixpkgs.nixlore.dev> <92941.rc453211349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92941#discussion_r453271305
X-GitHub-Login: philandstuff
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

The nixpkgs manual is already way too long and unfocused. I don’t want to add to that. 

We should maybe document the GitHub permissions thing somewhere, but this isn’t the doc section to do it.
