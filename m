From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cshatag: init at 2019-12-03
Date: Fri, 30 Oct 2020 00:43:34 +0000
Message-ID: <102102.rc514645336@nixpkgs.nixlore.dev>
In-Reply-To: <102102.patch.2aaf96301913@nixpkgs.nixlore.dev>
References: <102102@nixpkgs.nixlore.dev> <102102.patch.2aaf96301913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102102#discussion_r514645336
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cshatag/default.nix b/pkgs/os-specific/linux/cshatag/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    description = "A tool to detect silent data corruption";
> +    homepage = "https://github.com/rfjakob/cshatag";
> +    license = licenses.mit;
> +    platform = platforms.linux;
> +  };
> +
> +}
> +

```suggestion
}
```

GitHub does not show the final new line does it? If it does I did not mean to remove it.
