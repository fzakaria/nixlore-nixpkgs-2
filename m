From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aws: remove, recommend `awscli` / `awscli2`
Date: Wed, 21 Sep 2022 11:51:53 +0000
Message-ID: <176707.rc976409212@nixpkgs.nixlore.dev>
In-Reply-To: <176707.patch.9f25c265d680@nixpkgs.nixlore.dev>
References: <176707@nixpkgs.nixlore.dev> <176707.patch.9f25c265d680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176707#discussion_r976409212
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
> @@ -508,6 +508,14 @@
>            been removed due to lack of upstream maintenance.
>          </para>
>        </listitem>
> +      <listitem>
> +        <para>
> +          The <literal>aws</literal> package has been removed due to
> +          being abandoned by the upstream. It is recmomended to use

```suggestion
          being abandoned by the upstream. It is recommended to use
```
