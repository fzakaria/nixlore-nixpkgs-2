From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: finish up 20.09 release notes
Date: Fri, 23 Oct 2020 19:07:41 +0000
Message-ID: <101444.rc511089548@nixpkgs.nixlore.dev>
In-Reply-To: <101444.patch.1c7b9fdf919f@nixpkgs.nixlore.dev>
References: <101444@nixpkgs.nixlore.dev> <101444.patch.1c7b9fdf919f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101444#discussion_r511089548
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -243,20 +243,364 @@ GRANT ALL PRIVILEGES ON *.* TO 'mysql'@'localhost' WITH GRANT OPTION;
> [...]
> +     <listitem>
> +      <para>
> +       <xref linkend="opt-hardware.wooting.enable" /> support for Wooting keyboards.
> +      </para>
> +     </listitem>
> +     <listitem>
> +      <para>
> +       <xref linkend="opt-hardware.uinput.enable" /> loads uinput kernal module.

```suggestion
       <xref linkend="opt-hardware.uinput.enable" /> loads uinput kernel module.
```
