From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bikeshed: init at 3.3.2 & its dependencies
Date: Mon, 17 Jan 2022 20:06:45 +0000
Message-ID: <147036.rc786267863@nixpkgs.nixlore.dev>
In-Reply-To: <147036.rc754666157@nixpkgs.nixlore.dev>
References: <147036@nixpkgs.nixlore.dev> <147036.rc754666157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147036#discussion_r786267863
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.gitignore b/.gitignore
> @@ -3,7 +3,7 @@
>  .*.swp
>  .*.swo
>  .idea/
> -result
> +/result

~it does not even seem to be part of this PR, so let's not do any change at all to gitignore then~

nevermind, I see the renamed one now
