From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbxfs: init at 1.0.58
Date: Sat, 22 Jan 2022 19:24:39 +0000
Message-ID: <155134.rc790176639@nixpkgs.nixlore.dev>
In-Reply-To: <155134.patch.6b30949169f0@nixpkgs.nixlore.dev>
References: <155134@nixpkgs.nixlore.dev> <155134.patch.6b30949169f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155134#discussion_r790176639
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/dbxfs/default.nix b/pkgs/tools/filesystems/dbxfs/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +    description = "Allows you to mount your Dropbox folder as if it were a local filesystem or SMB share";
> +    homepage = "https://thelig.ht/code/dbxfs/";
> +    license = licenses.gpl3Plus;
> +    platforms = platforms.linux;
> +    maintainers = [ maintainers.mausch ];
> +  };
> +}
> +

One final new line to much.
