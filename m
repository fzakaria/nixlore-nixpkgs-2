From: "Kazimazi" <Kazimazi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium and Discord doesn't use xdg-open correctly when using sway
Date: Tue, 01 Sep 2020 20:50:48 +0000
Message-ID: <96897.c685125205@nixpkgs.nixlore.dev>
In-Reply-To: <96897@nixpkgs.nixlore.dev>
References: <96897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96897#issuecomment-685125205
X-GitHub-Login: Kazimazi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you tried configuring xdg using https://unix.stackexchange.com/a/59088 ?

I'm not sure how to do it, although xdg.mime.enable is true by default, xdg tools are not available on PATH when I use sway unlike on for say bspwm.
