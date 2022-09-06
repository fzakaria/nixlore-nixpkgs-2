From: "jcs090218" <jcs090218@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eask: init at 0.6.43
Date: Tue, 06 Sep 2022 03:47:21 +0000
Message-ID: <189789.rc963226719@nixpkgs.nixlore.dev>
In-Reply-To: <189789.rc963142594@nixpkgs.nixlore.dev>
References: <189789@nixpkgs.nixlore.dev> <189789.rc963142594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189789#discussion_r963226719
X-GitHub-Login: jcs090218
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
> @@ -7,6 +7,7 @@
>  , "@bitwarden/cli"
>  , "@commitlint/cli"
>  , "@commitlint/config-conventional"
> +, "@emacs-eask/eask"

Just to confirm, so you want me to rename the package to `@emacs-eask/cli`?

**Edit:** I have renamed the package to `@emacs-eask/cli` anyway since I think it's better with fewer confusions.
