From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asciidoctor: 2.0.10 -> 2.0.12
Date: Tue, 02 Mar 2021 23:54:12 +0000
Message-ID: <114880.rc585998438@nixpkgs.nixlore.dev>
In-Reply-To: <114880.patch.7a180bb2ea0e@nixpkgs.nixlore.dev>
References: <114880@nixpkgs.nixlore.dev> <114880.patch.7a180bb2ea0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114880#discussion_r585998438
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/asciidoctor/gemset.nix b/pkgs/tools/typesetting/asciidoctor/gemset.nix
> @@ -421,3 +450,4 @@
>      version = "1.5.1";
>    };
>  }
> +

Please remove this extra final new line.
