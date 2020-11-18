From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gthumb: 3.10.0 -> 3.10.1
Date: Wed, 18 Nov 2020 20:09:13 +0000
Message-ID: <104152.r533833668@nixpkgs.nixlore.dev>
In-Reply-To: <104152@nixpkgs.nixlore.dev>
References: <104152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104152#pullrequestreview-533833668
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

[Changes](https://ftp.gnome.org/pub/GNOME/sources/gthumb/3.10/gthumb-3.10.1.news) look okay.

> version 3.10.1
> --------------
> 
>  User visible changes:
> 
>   * Exit fullscreen when pressing Esc in fullscreen mode.
>   * Search editor: focus the newly added filter selector.
>   * File list: reset vertical scroll position after changing directory.
>   * Preferences dialog: increase width for extensions and shortcuts lists.
> 
>  Bugs fixed:
> 
>   * WebP loader: fixed an infinite loop when the operation is cancelled. (Jürg Billeter)
>   * Jpeg loader: fixed crash in case of some malformed jpegs. (Joerg Fellmann)
>   * Fixed crash when selecting other images after deleting. ([#126](https://gitlab.gnome.org/GNOME/gthumb/issues/126))
>   * Fixed long UI freeze after cutting/pasting many files.
> 
> Translations:

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
