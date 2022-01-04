From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bird-lg : add package and create service
Date: Tue, 04 Jan 2022 22:12:15 +0000
Message-ID: <153481.rc778422072@nixpkgs.nixlore.dev>
In-Reply-To: <153481.patch.0f63bd3ba84c@nixpkgs.nixlore.dev>
References: <153481@nixpkgs.nixlore.dev> <153481.patch.0f63bd3ba84c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153481#discussion_r778422072
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
> @@ -51,6 +51,13 @@
>            <link linkend="opt-services.aesmd.enable">services.aesmd</link>.
>          </para>
>        </listitem>
> +      <listitem>
> +        <para>
> +          <link xlink:href="https://github.com/xddxdd/bird-lg-go">bird-lg</link>,
> +          a BGP looking for Bird Routing. Available as

```suggestion
          a BGP looking glass for Bird Routing. Available as
```
