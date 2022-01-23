From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: 1.6.1 -> 1.7
Date: Sun, 23 Jan 2022 18:49:37 +0000
Message-ID: <151902.c1019544156@nixpkgs.nixlore.dev>
In-Reply-To: <151902@nixpkgs.nixlore.dev>
References: <151902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151902#issuecomment-1019544156
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we want to keep 1.6 around for the time being to accommodate Electron
users?

On Sun, 23 Jan 2022, 19:46 Michael Weiss, ***@***.***> wrote:

> Ok, so from my point of view this is ready to be merged as is. I'm running
> RC3 on my main setup since it was released and didn't notice any new issues
> so far (apart from not being able to use the Wayland support of Electron
> apps (but luckily I don't need any Electron apps anymore) - that isn't a
> Sway bug though and there's still XWayland or nested Wayland compositors).
> The diff also looks good to me (a few additional changes but still a clean
> diff). So I suggest we merge this :) Or are there any objections left?
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/151902#issuecomment-1019543649>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/ABV7PJZYWS3J3N2XD5QJOY3UXREJHANCNFSM5KVLSJNQ>
> .
> Triage notifications on the go with GitHub Mobile for iOS
> <https://apps.apple.com/app/apple-store/id1477376905?ct=notification-email&mt=8&pt=524675>
> or Android
> <https://play.google.com/store/apps/details?id=com.github.android&referrer=utm_campaign%3Dnotification-email%26utm_medium%3Demail%26utm_source%3Dgithub>.
>
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
