From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stale-bot: TL;DR tweak
Date: Mon, 26 Oct 2020 17:55:51 +0000
Message-ID: <101781.rc512159747@nixpkgs.nixlore.dev>
In-Reply-To: <101781.patch.e1a0f94ae74f@nixpkgs.nixlore.dev>
References: <101781@nixpkgs.nixlore.dev> <101781.patch.e1a0f94ae74f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101781#discussion_r512159747
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/stale.yml b/.github/stale.yml
> @@ -6,5 +6,5 @@ exemptLabels:
>    - "2.status: never-stale"
>  staleLabel: "2.status: stale"
>  markComment: |
> -  [Nixpkgs stale bot info](https://github.com/NixOS/nixpkgs/blob/master/.github/STALE-BOT.md)
> +  I marked this as stale due to inactivity. &rarr; [More Info](https://github.com/NixOS/nixpkgs/blob/master/.github/STALE-BOT.md)

```suggestion
  I marked this as stale due to inactivity. &rarr; [More info](https://github.com/NixOS/nixpkgs/blob/master/.github/STALE-BOT.md)
```
