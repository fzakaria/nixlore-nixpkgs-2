From: "henkery" <henkery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunatask: init at version 1.6.4
Date: Fri, 14 Apr 2023 15:09:05 +0000
Message-ID: <207997.rc1166957074@nixpkgs.nixlore.dev>
In-Reply-To: <207997.rc1162993571@nixpkgs.nixlore.dev>
References: <207997@nixpkgs.nixlore.dev> <207997.rc1162993571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207997#discussion_r1166957074
X-GitHub-Login: henkery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/lunatask/default.nix b/pkgs/applications/misc/lunatask/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  meta = with lib; {
> +    description = "An all-in-one encrypted todo list, notebook, habit and mood tracker, pomodoro timer, and journaling app";
> +    longDescription = ''
> +      Lunatask is an all-in-one encrypted todo list, notebook, habit and mood tracker, pomodoro timer, and journaling app. It remembers stuff for you and keeps track of your mental health.
> +    '';
> +    homepage = "https://lunatask.app";
> +    downloadPage = "https://lunatask.app/download";
> +    license = licenses.unfree;

Filled in
