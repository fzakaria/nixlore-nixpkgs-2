From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] lisp-modules: replace with an implementation based on github:uthar/nix-cl
Date: Thu, 02 Mar 2023 16:40:52 +0000
Message-ID: <218870.rc1123403831@nixpkgs.nixlore.dev>
In-Reply-To: <218870.rc1123396534@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev> <218870.rc1123396534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870#discussion_r1123403831
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/COPYING b/pkgs/development/lisp-modules/COPYING
> @@ -0,0 +1,22 @@
> +Copyright 2021-2023 Kasper Gałkowski
> +
> +Redistribution and use in source and binary forms, with or without
> +modification, are permitted provided that the following conditions are met:

The code for importing from Quicklisp is already in the separate `import` directory
