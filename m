From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3-resurrect: init at 1.4.3
Date: Fri, 27 Nov 2020 18:22:24 +0000
Message-ID: <97480.rc531724824@nixpkgs.nixlore.dev>
In-Reply-To: <97480.patch.0fb5623d21a1@nixpkgs.nixlore.dev>
References: <97480@nixpkgs.nixlore.dev> <97480.patch.0fb5623d21a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97480#discussion_r531724824
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/i3-resurrect.nix b/pkgs/applications/window-managers/i3/i3-resurrect.nix
> @@ -0,0 +1,23 @@
> [...]
> +    homepage = "https://github.com/JonnyHaystack/i3-resurrect";
> +    description = "A simple but flexible solution to saving and restoring i3 workspaces";
> +    license = licenses.gpl3;
> +    platforms= platforms.linux;
> +    maintainers = with maintainers; [ vldn-dev ];
> +  };
> +}
> +

```suggestion
}
```
