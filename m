From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] nixos/manual: convert module chapters to markdown
Date: Thu, 05 Jan 2023 07:02:08 +0000
Message-ID: <208983.rc1062162151@nixpkgs.nixlore.dev>
In-Reply-To: <208983.rc1061977770@nixpkgs.nixlore.dev>
References: <208983@nixpkgs.nixlore.dev> <208983.rc1061977770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208983#discussion_r1062162151
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/i18n/input-method/default.xml b/nixos/modules/i18n/input-method/default.xml
> @@ -60,8 +60,8 @@
> 
>  <programlisting>

for what it's worth it looks like pandoc won't let us set a double language tag without *even more* filters. and we already have way too many of those to be honest :(
