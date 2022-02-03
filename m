From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update liquidsoap to 2.0.5
Date: Thu, 03 Feb 2022 15:37:48 +0000
Message-ID: <140777.c1029116570@nixpkgs.nixlore.dev>
In-Reply-To: <140777@nixpkgs.nixlore.dev>
References: <140777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140777#issuecomment-1029116570
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are unfortunately still things which don't work properly. I've been a
little blocked for time lately but plan on moving some of the more obvious
package upgrades/clean ups to separate prs like suggested before.

Then we can merge liquidsoap with the modules that work and leave the rest
as future work.

I'm not happy with the hacks to get version numbers in as well and would
like to get some feedback from somone with more ocaml experience as to what
the proper solution would be.

On Thu, 3 Feb 2022, 16:32 Lassulus, ***@***.***> wrote:

> would be glad to see this merged. can you maybe fix the merge conflict and
> then we could check if anything fails and if not merge it?
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/140777#issuecomment-1029110898>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAHR4LYBZ3GDKW5VJCRRLHTUZKNYZANCNFSM5FPEK43A>
> .
> Triage notifications on the go with GitHub Mobile for iOS
> <https://apps.apple.com/app/apple-store/id1477376905?ct=notification-email&mt=8&pt=524675>
> or Android
> <https://play.google.com/store/apps/details?id=com.github.android&referrer=utm_campaign%3Dnotification-email%26utm_medium%3Demail%26utm_source%3Dgithub>.
>
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
