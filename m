From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: document how to install over a serial port
Date: Sun, 25 Apr 2021 08:23:41 +0000
Message-ID: <118993.rc619774073@nixpkgs.nixlore.dev>
In-Reply-To: <118993.rc619391781@nixpkgs.nixlore.dev>
References: <118993@nixpkgs.nixlore.dev> <118993.rc619391781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118993#discussion_r619774073
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
> @@ -46,6 +46,12 @@
>     to increase the font size.
>    </para>
> 
> +  <para>
> +    To install over a <link xlink:href="https://en.wikipedia.org/wiki/Serial_port">serial port</link>

I added that link to allow readers to get more context on what a serial port, in case they were unaware whether this documentation applied to them.

I'm happy to remove this link, however.
