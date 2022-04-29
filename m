From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kompute: init at 0.8.1
Date: Fri, 29 Apr 2022 18:30:29 +0000
Message-ID: <169891.rc862046463@nixpkgs.nixlore.dev>
In-Reply-To: <169891.rc862045800@nixpkgs.nixlore.dev>
References: <169891@nixpkgs.nixlore.dev> <169891.rc862045800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169891#discussion_r862046463
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kompute/default.nix b/pkgs/development/libraries/kompute/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +      Qualcomm, NVIDIA & friends). Blazing fast, mobile-enabled,
> +      asynchronous and optimized for advanced GPU data
> +      processing usecases. Backed by the Linux Foundation"
> +    '';
> +    homepage = "https://kompute.cc/";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ atila ];
> +    platforms = platforms.all;

Oh I can't thank you enough for reviewing one of my PRs again. I will restrict it then, I only have a linux machine :/
