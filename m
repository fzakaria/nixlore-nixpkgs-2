From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/doc: convert Chapter 49, 50, 51, 52, 53, 54 to CommonMark
Date: Sat, 03 Jul 2021 13:18:17 +0000
Message-ID: <129083.rc663364549@nixpkgs.nixlore.dev>
In-Reply-To: <129083.patch.9f7f6d225672@nixpkgs.nixlore.dev>
References: <129083@nixpkgs.nixlore.dev> <129083.patch.9f7f6d225672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129083#discussion_r663364549
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/administration/rebooting.chapter.md b/nixos/doc/manual/administration/rebooting.chapter.md
> @@ -0,0 +1,31 @@
> [...]
> +
> +```ShellSession
> +# systemctl kexec
> +```
> +
> +The machine can be suspended to RAM (if supported) using `systemctl
> +  suspend`, and suspended to disk using `systemctl
> +  hibernate`.

```suggestion
The machine can be suspended to RAM (if supported) using `systemctl  suspend`, and suspended to disk using `systemctl hibernate`.
```
