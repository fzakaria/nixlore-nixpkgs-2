From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc: add systemd chapter
Date: Thu, 16 Dec 2021 23:07:23 +0000
Message-ID: <142282.rc770982123@nixpkgs.nixlore.dev>
In-Reply-To: <142282.patch.692b73cf1968@nixpkgs.nixlore.dev>
References: <142282@nixpkgs.nixlore.dev> <142282.patch.692b73cf1968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142282#discussion_r770982123
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/systemd.chapter.md b/nixos/doc/manual/development/systemd.chapter.md
> @@ -0,0 +1,51 @@
> +# Systemd  {#sec-systemd}
> +
> +Systemd is a building block of most nixos modules.
> +
> +From the [project's webpage](https://systemd.io/)
> +```

This isn't code but a quote. You should probably use `> ` syntax instead.
