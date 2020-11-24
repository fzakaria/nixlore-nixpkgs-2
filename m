From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cerebral-debugger: init at 3.1.0
Date: Tue, 24 Nov 2020 23:00:17 +0000
Message-ID: <103027.rc529975515@nixpkgs.nixlore.dev>
In-Reply-To: <103027.patch.4e2edcd72800@nixpkgs.nixlore.dev>
References: <103027@nixpkgs.nixlore.dev> <103027.patch.4e2edcd72800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103027#discussion_r529975515
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cerebral-debugger/default.nix b/pkgs/development/cerebral-debugger/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +      at any particular time.
> +    '';
> +    homepage = "https://github.com/cerebral/cerebral-debugger";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ scalavision ];
> +    platforms = platforms.linux;
> +  };
> +

```suggestion
  };
```
