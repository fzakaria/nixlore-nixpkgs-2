From: "jnetod" <jnetod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pru: init at 0.2.1
Date: Thu, 24 Feb 2022 02:14:06 +0000
Message-ID: <147653.rc813490114@nixpkgs.nixlore.dev>
In-Reply-To: <147653.patch.98fd8b692832@nixpkgs.nixlore.dev>
References: <147653@nixpkgs.nixlore.dev> <147653.patch.98fd8b692832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147653#discussion_r813490114
X-GitHub-Login: jnetod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/pru/Gemfile.lock b/pkgs/tools/text/pru/Gemfile.lock
> @@ -0,0 +1,13 @@
> [...]
> +  specs:
> +    pru (0.2.1)
> +
> +PLATFORMS
> +  ruby
> +
> +DEPENDENCIES
> +  pru!

```suggestion
  pru
```
