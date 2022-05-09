From: "grindhold" <grindhold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgtkflow: init at 0.8.0
Date: Mon, 09 May 2022 09:51:19 +0000
Message-ID: <172050.rc867836478@nixpkgs.nixlore.dev>
In-Reply-To: <172050.rc867830835@nixpkgs.nixlore.dev>
References: <172050@nixpkgs.nixlore.dev> <172050.rc867830835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172050#discussion_r867836478
X-GitHub-Login: grindhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgtkflow/default.nix b/pkgs/development/libraries/libgtkflow/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    homepage = "https://notabug.org/grindhold/libgtkflow";
> +    maintainers = with maintainers; [ grindhold ];
> +    license = licenses.lgpl3Plus;
> +    platforms = platforms.unix;
> +  };
> +}
> +
> +

done
