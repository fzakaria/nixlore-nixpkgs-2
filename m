From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sip_5: init at 5.5.0
Date: Fri, 01 Jan 2021 11:32:15 +0000
Message-ID: <108041.rc550759548@nixpkgs.nixlore.dev>
In-Reply-To: <108041.rc550493540@nixpkgs.nixlore.dev>
References: <108041@nixpkgs.nixlore.dev> <108041.rc550493540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108041#discussion_r550759548
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sip5/default.nix b/pkgs/development/python-modules/sip5/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    sha256 = "1idaivamp1jvbbai9yzv471c62xbqxhaawccvskaizihkd0lq0jx";
> +  };
> +
> +  meta = with lib; {
> +    description = "Creates C++ bindings for Python modules";
> +    homepage    = "http://www.riverbankcomputing.co.uk/";
> +    license     = licenses.gpl3Only;
> +    platforms   = platforms.all;

Line removed.
