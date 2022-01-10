From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maubot: init at 0.4.1
Date: Mon, 10 Jan 2022 14:29:56 +0000
Message-ID: <154261.rc781240170@nixpkgs.nixlore.dev>
In-Reply-To: <154261.patch.fc6648afed3a@nixpkgs.nixlore.dev>
References: <154261@nixpkgs.nixlore.dev> <154261.patch.fc6648afed3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154261#discussion_r781240170
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/maubot/default.nix b/pkgs/tools/networking/maubot/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  meta = with lib; {
> +    description = "A plugin-based Matrix bot system written in Python";
> +    homepage = "https://github.com/maubot/maubot/";
> +    license = licenses.agpl3Plus;
> +    maintainers = with maintainers; [ chayleaf ];
> +  };
> +}
> +

```suggestion
```
