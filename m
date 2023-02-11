From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] graalvm*-ce: refactor, 22.3.0 -> 22.3.1
Date: Sat, 11 Feb 2023 17:28:03 +0000
Message-ID: <215583.rc1103668188@nixpkgs.nixlore.dev>
In-Reply-To: <215583.patch.542c88f871e7@nixpkgs.nixlore.dev>
References: <215583@nixpkgs.nixlore.dev> <215583.patch.542c88f871e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215583#discussion_r1103668188
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition/graalvm11-ce-sources.json b/pkgs/development/compilers/graalvm/community-edition/graalvm11-ce-sources.json
> @@ -1,5 +1,5 @@
>  {

Delete this file since it is not needed anymore.
