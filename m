From: "jfvillablanca" <jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnote: init at v44.0
Date: Tue, 09 May 2023 22:08:15 +0000
Message-ID: <230423.rc1189177006@nixpkgs.nixlore.dev>
In-Reply-To: <230423.rc1188562655@nixpkgs.nixlore.dev>
References: <230423@nixpkgs.nixlore.dev> <230423.rc1188562655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230423#discussion_r1189177006
X-GitHub-Login: jfvillablanca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/gnote/default.nix b/pkgs/applications/office/gnote/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    hash = "sha256-bC50M87fwxhETsUZSi0zFrEIwZt8aUAMWeHi8Bj6z/g=";
> +  };
> +
> +  buildInputs = [
> +    glib
> +  ];
> +
> +  nativeBuildInputs = [

Thank you
