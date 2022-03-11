From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubemq: init kubemq-community at 2.2.12 and kubemqctl at 3.5.1
Date: Fri, 11 Mar 2022 11:02:51 +0000
Message-ID: <163657.rc824610602@nixpkgs.nixlore.dev>
In-Reply-To: <163657.r907071182@nixpkgs.nixlore.dev>
References: <163657@nixpkgs.nixlore.dev> <163657.r907071182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163657#discussion_r824610602
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
> @@ -105,6 +105,22 @@
>            a kernel module for mounting the Apple File System (APFS).
>          </para>
>        </listitem>
> +      <listitem>

Release notes aren't needed for new packages, they should be removed.
