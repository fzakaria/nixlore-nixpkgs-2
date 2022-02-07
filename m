From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd: Implement reload triggers
Date: Mon, 07 Feb 2022 17:03:32 +0000
Message-ID: <157329.rc800868935@nixpkgs.nixlore.dev>
In-Reply-To: <157329.r874948700@nixpkgs.nixlore.dev>
References: <157329@nixpkgs.nixlore.dev> <157329.r874948700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157329#discussion_r800868935
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/activation-script.section.xml b/nixos/doc/manual/from_md/activation-script.section.xml
> @@ -0,0 +1,33 @@
> +<section xmlns="http://docbook.org/ns/docbook" xmlns:xlink="http://www.w3.org/1999/xlink" xml:id="sec-activation-script">
> +  <title>Activation script</title>
> +  <para>
> +    The activation script is a bash script called to activate the new
> +    configuration. Since its contents are dependant on your system
> +    configuration, the contents may differ. This chapter explains how
> +    the script works in general, and some common NixOS snippets. Please

```suggestion
    the script works in general and some common NixOS snippets. Please
```
