From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/test-driver: add polling_condition
Date: Sat, 08 Jan 2022 17:26:32 +0000
Message-ID: <146905.c1008071471@nixpkgs.nixlore.dev>
In-Reply-To: <146905@nixpkgs.nixlore.dev>
References: <146905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146905#issuecomment-1008071471
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A test suite (both unit tests and integration texts) to assure that the
test driver behaves as expected would be nice to have anyways. Definitely
willing to make a start with that

On Sat, 8 Jan 2022, 13:14 Jacek Galowicz, ***@***.***> wrote:

> thank you very much for your patience. the code looks good.
>
> as it makes the test driver more complicated with another public
> interface, i would feel much better having a test that tries to test the
> polling condition behavior for correctness. can you write one for that,
> too? we can merge this pull request before and then have another pr for the
> test to relieve you from the burden of potential rebasing.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/146905#issuecomment-1007972037>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/ABV7PJ7RAIR7HYFVQHCY2HDUVATARANCNFSM5IPL2RHA>
> .
> Triage notifications on the go with GitHub Mobile for iOS
> <https://apps.apple.com/app/apple-store/id1477376905?ct=notification-email&mt=8&pt=524675>
> or Android
> <https://play.google.com/store/apps/details?id=com.github.android&referrer=utm_campaign%3Dnotification-email%26utm_medium%3Demail%26utm_source%3Dgithub>.
>
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
