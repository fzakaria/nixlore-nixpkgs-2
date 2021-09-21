From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_mkdocs:_1.2.1_->_1.2.2_pymdown-extensions:_init?= =?utf-8?q?_at_8.2_mkdocs-materia=E2=80=A6?=
Date: Tue, 21 Sep 2021 16:33:35 +0000
Message-ID: <138807.rc713222130@nixpkgs.nixlore.dev>
In-Reply-To: <138807.patch.8cf340a8e783@nixpkgs.nixlore.dev>
References: <138807@nixpkgs.nixlore.dev> <138807.patch.8cf340a8e783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138807#discussion_r713222130
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymdown-extensions/default.nix b/pkgs/development/python-modules/pymdown-extensions/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  version = "8.2";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1x560b57mabn534vylzbnxx970nfwh0iz2scqvwi04wymm5aknmn";
> +  };
> +
> +

```suggestion

```
