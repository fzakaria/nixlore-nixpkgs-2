From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: octave: editor default color scheme has terrible contrast if system is using dark mode
Date: Fri, 13 Mar 2026 10:42:11 +0000
Message-ID: <215747.c4054197678@nixpkgs.nixlore.dev>
In-Reply-To: <215747@nixpkgs.nixlore.dev>
References: <215747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215747#issuecomment-4054197678
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Windows 11, Octave 11.1.0, issue still a problem. Workaround => Edit => Preferences => Editor Styles =>
> 
>   * Single-Quoted and Double Quoted Strings Color = #a35a00
>   * Keyword color = #0187cf
>   * Operator color = #d0d0d0
>   * Number color = #00bcbc
>     Becomes somewhat readable at least on my screen.

I doubt that you use Windows with Nix @didi1357 . This issue tracker is meant for Octave users that installed it via Nix.

Since this is an upstream issue and _this_ issue is getting more attention then it should, I'm closing it. Please follow the upstream report:

https://savannah.gnu.org/bugs/index.php?65472
