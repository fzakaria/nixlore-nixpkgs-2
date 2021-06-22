From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: add section on sshfs file systems
Date: Tue, 22 Jun 2021 18:53:17 +0000
Message-ID: <127783.rc656496848@nixpkgs.nixlore.dev>
In-Reply-To: <127783.patch.21a5268b26fc@nixpkgs.nixlore.dev>
References: <127783@nixpkgs.nixlore.dev> <127783.patch.21a5268b26fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127783#discussion_r656496848
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/configuration/sshfs-file-systems.section.xml b/nixos/doc/manual/from_md/configuration/sshfs-file-systems.section.xml
> @@ -0,0 +1,137 @@
> +<section xmlns="http://docbook.org/ns/docbook" xmlns:xlink="http://www.w3.org/1999/xlink" xml:id="sec-sshfs-file-systems">
> +  <title>SSHFS File Systems</title>
> +  <para>
> +    <link xlink:href="sshfs">SSHFS</link> is a
> +    <link xlink:href="fuse">FUSE</link> filesystem that allows easy

~~Sorry, I guess the style of Markdown links where you define the href later is not working with our Markdown to Docbook translation. Can you use the normal link style?~~

![image](https://user-images.githubusercontent.com/4804/122983081-75ac4280-d350-11eb-85d3-74c6c7fa5442.png)
