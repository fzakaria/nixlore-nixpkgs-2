From: "matti-kariluoma" <matti-kariluoma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] candle: write user settings to ~/.config/candle, not ${candle}/bin
Date: Wed, 18 Aug 2021 22:10:04 +0000
Message-ID: <134605.c901462507@nixpkgs.nixlore.dev>
In-Reply-To: <134605@nixpkgs.nixlore.dev>
References: <134605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134605#issuecomment-901462507
X-GitHub-Login: matti-kariluoma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing to add to this discussion, and I relinquish my role as
maintainer, nominating @gmfawcett

On Aug 18 2021 09:58, Aaron Andersen wrote:
>
> ***@***.**** commented on this pull request.
>
> ------------------------------------------------------------------------
>
> In pkgs/applications/misc/candle/candle-settings.diff
> <https://github.com/NixOS/nixpkgs/pull/134605#discussion_r691322388>:
>
> > @@ -0,0 +1,7 @@
> +--- a/frmmain.cpp	1969-12-31 19:00:01.000000000 -0500
> ++++ b/frmmain.cpp	2021-08-16 22:17:17.502429125 -0400
> +@@ -88,1 +88,3 @@
> +-    m_settingsFileName = qApp->applicationDirPath() + "/settings.ini";
>
> That all sounds great 👍
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/134605#discussion_r691322388>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AACEKPBUQYDEUFP7SWPHQ6DT5PDC7ANCNFSM5CLHU7TA>.
> Triage notifications on the go with GitHub Mobile for iOS
> <https://apps.apple.com/app/apple-store/id1477376905?ct=notification-email&mt=8&pt=524675>
> or Android
> <https://play.google.com/store/apps/details?id=com.github.android&utm_campaign=notification-email>.
>
