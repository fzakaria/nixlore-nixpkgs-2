From: "wd15" <wd15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.fipy: 3.4.1 -> 3.4.2.1
Date: Wed, 17 Mar 2021 19:51:42 +0000
Message-ID: <116567.rc596335295@nixpkgs.nixlore.dev>
In-Reply-To: <116567.rc596326143@nixpkgs.nixlore.dev>
References: <116567@nixpkgs.nixlore.dev> <116567.rc596326143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116567#discussion_r596335295
X-GitHub-Login: wd15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fipy/default.nix b/pkgs/development/python-modules/fipy/default.nix
> @@ -42,8 +41,6 @@ in
>        openssh
>      ] ++ lib.optionals isPy27 [ pysparse ] ++ not_darwin_inputs;

done
