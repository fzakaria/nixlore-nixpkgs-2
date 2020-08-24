From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.swspotify: init at 1.2.1, swaglyrics: init at 1.2.2
Date: Mon, 24 Aug 2020 01:13:55 +0000
Message-ID: <96051.rc475295234@nixpkgs.nixlore.dev>
In-Reply-To: <96051.rc475241774@nixpkgs.nixlore.dev>
References: <96051@nixpkgs.nixlore.dev> <96051.rc475241774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96051#discussion_r475295234
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests/default.nix b/pkgs/development/python-modules/requests/default.nix
> @@ -4,11 +4,11 @@
> [...]
>    pname = "requests";
> -  version = "2.23.0";
> +  version = "2.24.0";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "1rhpg0jb08v0gd7f19jjiwlcdnxpmqi1fhvw7r4s9avddi4kvx5k";
> +    sha256 = "06r3017hz0hzxv42gpg73l8xvdjbzw7q904ljvp36b5p3l9rlmdk";

Ok, commit dropped.
