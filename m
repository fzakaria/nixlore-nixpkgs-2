From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ydotool: module init
Date: Mon, 06 Mar 2023 07:33:05 +0000
Message-ID: <191911.rc1126033310@nixpkgs.nixlore.dev>
In-Reply-To: <191911.patch.a6a168353549@nixpkgs.nixlore.dev>
References: <191911@nixpkgs.nixlore.dev> <191911.patch.a6a168353549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191911#discussion_r1126033310
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -34,6 +34,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - [fzf](https://github.com/junegunn/fzf), a command line fuzzyfinder. Available as [programs.fzf](#opt-programs.fzf.fuzzyCompletion).
>  
> +- [ydotool](https://github.com/ReimuNotMoe/ydotool), Generic command-line automation tool. Available as [programs.ydotool](#opt-programs.ydotool.enable).

```suggestion
- [ydotool](https://github.com/ReimuNotMoe/ydotool), Generic command-line automation tool. Available as [services.ydotool](#opt-services.ydotool.enable).
```
