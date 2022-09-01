From: "GenericNerdyUsername" <GenericNerdyUsername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SFTP deployment is boken in JetBrains IDEs on unstable (since 2022.2 versions)
Date: Thu, 01 Sep 2022 18:31:27 +0000
Message-ID: <189298.c1234639377@nixpkgs.nixlore.dev>
In-Reply-To: <189298@nixpkgs.nixlore.dev>
References: <189298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189298#issuecomment-1234639377
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`java/lang/constant/Constable` was added in [java 12](https://stackoverflow.com/a/68541202), but the jetbrains jdk in nixpkgs is version 11. #183763 should fix this.
