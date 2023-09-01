From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.restinstance: init at 1.3.0
Date: Fri, 01 Sep 2023 09:21:34 +0000
Message-ID: <252734.rc1312793576@nixpkgs.nixlore.dev>
In-Reply-To: <252734.patch.1af5cdc39ee3@nixpkgs.nixlore.dev>
References: <252734@nixpkgs.nixlore.dev> <252734.patch.1af5cdc39ee3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252734#discussion_r1312793576
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -141,6 +141,8 @@ In addition to numerous new and updated packages, this release has the following
>  
>  - [ReGreet](https://github.com/rharish101/ReGreet), a clean and customizable greeter for greetd. Available as [programs.regreet](#opt-programs.regreet.enable).
>  
> +- [RESTinstnace](https://github.com/asyrjasalo/RESTinstance), robotframework library for REST interfaces.

This Python module will not be part of 23.05. The next release will be 23.11.

Personally I don't think that users will benefit of a listing of all new Python modules which will be available but it's your call.
