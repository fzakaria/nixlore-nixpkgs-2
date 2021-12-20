From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngn-k: unstable-2021-08-30 -> unstable-2021-12-17
Date: Mon, 20 Dec 2021 18:10:23 +0000
Message-ID: <151118.rc772573314@nixpkgs.nixlore.dev>
In-Reply-To: <151118.rc772570289@nixpkgs.nixlore.dev>
References: <151118@nixpkgs.nixlore.dev> <151118.rc772570289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151118#discussion_r772573314
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ngn-k/default.nix b/pkgs/development/interpreters/ngn-k/default.nix
> @@ -31,21 +31,27 @@ useStdenv.mkDerivation {
>      # make self-reference for LICENSE
>      substituteAllInPlace repl.k

Done.
