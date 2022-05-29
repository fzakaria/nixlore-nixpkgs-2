From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: improve install instructions
Date: Sun, 29 May 2022 21:35:29 +0000
Message-ID: <175128.rc884327109@nixpkgs.nixlore.dev>
In-Reply-To: <175128.patch.f701bd59860f@nixpkgs.nixlore.dev>
References: <175128@nixpkgs.nixlore.dev> <175128.patch.f701bd59860f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175128#discussion_r884327109
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
> @@ -1,30 +1,147 @@
> [...]
> +     data is still on the disk!
> +     :::
> +
> +8.   Check the choices you made in the "Summary" and click "Install".
> +
> +     ::: {.note}
> +     The install takes about 15 minutes. The time varies based on the selected
> +     desktop, internet speed and disk write speed.

```suggestion
     The installation process can take about 15 minutes. The time varies based on the selected
     desktop environment, internet connection speed and disk read/write speed.
```
