From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fusesoc: init at 1.12.0
Date: Sat, 06 May 2023 18:53:45 +0000
Message-ID: <215001.rc1186733769@nixpkgs.nixlore.dev>
In-Reply-To: <215001.patch.1ff224888583@nixpkgs.nixlore.dev>
References: <215001@nixpkgs.nixlore.dev> <215001.patch.1ff224888583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215001#discussion_r1186733769
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/fusesoc/default.nix b/pkgs/tools/package-management/fusesoc/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    homepage = "https://github.com/olofk/fusesoc";
> +    description = "A package manager and build tools for HDL code";
> +    maintainers = with maintainers; [ genericnerdyusername ];
> +    license = licenses.bsd3;
> +  };
> +}
> +
> +

```suggestion
}
```
