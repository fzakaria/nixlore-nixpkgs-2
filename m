From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] asusctl, supergfxctl: init, add nixos modules
Date: Sat, 03 Dec 2022 07:40:13 +0000
Message-ID: <201081.c1336105740@nixpkgs.nixlore.dev>
In-Reply-To: <201081@nixpkgs.nixlore.dev>
References: <201081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201081#issuecomment-1336105740
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a good point.
When I created the asusctl service I used this name because the project is
called this on gitlab. However I agree that we can change at least the name
of the service because in the repo the service  file is named asusd too.

On Sat, Dec 3, 2022, 06:32 Anirudh Oppiliappan ***@***.***>
wrote:

> Very minor nit: wouldn't it make more sense naming the services asusd and
> supergfxd, as opposed to *ctl?
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/201081#issuecomment-1336067193>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAJJJECHKX5PMWBHKUQEWGLWLLLQXANCNFSM6AAAAAAR7GVEWM>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
