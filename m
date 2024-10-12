From: "haizaar" <haizaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFP: Video DownloadHelper Companion App (vdhcoapp)
Date: Sat, 12 Oct 2024 07:00:39 +0000
Message-ID: <112046.c2408427369@nixpkgs.nixlore.dev>
In-Reply-To: <112046@nixpkgs.nixlore.dev>
References: <112046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112046#issuecomment-2408427369
X-GitHub-Login: haizaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

N. M

On Thu, 10 Oct 2024, 05:00 Shawn8901, ***@***.***> wrote:

> I havent had yet any problems with having FF installed via home manager.
>
> Here the according snippet is:
>
>     programs.firefox.nativeMessagingHosts = [ pkgs.vdhcoapp ];
>
> That will lead to having the required symlinks in ~/.mozilla (where the
> manual install also places the files).
> So in case you are using Home Manger, and there is no other option
> missing, could also consider switching your FF install to Home Manager.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/112046#issuecomment-2402952552>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAAOGWJJKCGHLRMBTA4NOCTZ2VVLPAVCNFSM4XFA2KWKU5DIOJSWCZC7NNSXTN2JONZXKZKDN5WW2ZLOOQ5TENBQGI4TKMRVGUZA>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
