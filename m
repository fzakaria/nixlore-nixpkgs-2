From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: isso: javascript files not generated during packaging
Date: Fri, 06 Aug 2021 17:47:33 +0000
Message-ID: <129277.c894418115@nixpkgs.nixlore.dev>
In-Reply-To: <129277@nixpkgs.nixlore.dev>
References: <129277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129277#issuecomment-894418115
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't understand your remark.
They're getting these files from 'make js' :)

Le ven. 6 août 2021 à 19:36, Benjamin Asbach ***@***.***> a
écrit :

> I'm also not familiar with packaging js stuff so thanks for the effort! If
> all else fails we could also just fetch the prebuilt .js files
>
> We should be able to make it work :-) as comments.lahfa.xyz is running
> isso on NixOS without any issue regarding the generated JS files :P
>
> I don't know where they include isso. But I think they need to get these
> javascript files from somewhere else.
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/129277#issuecomment-894412148>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AACMZRFRXZDMPWOTME5M6PTT3QMRLANCNFSM47ZSZN3A>
> .
> Triage notifications on the go with GitHub Mobile for iOS
> <https://apps.apple.com/app/apple-store/id1477376905?ct=notification-email&mt=8&pt=524675>
> or Android
> <https://play.google.com/store/apps/details?id=com.github.android&utm_campaign=notification-email>
> .
>
