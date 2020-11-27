From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ATS2: add support for Darwin platform with a GCC toolchain
Date: Fri, 27 Nov 2020 12:52:06 +0000
Message-ID: <89283.c734821078@nixpkgs.nixlore.dev>
In-Reply-To: <89283@nixpkgs.nixlore.dev>
References: <89283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89283#issuecomment-734821078
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a problem with 0.4.2 currently; it resorts 0.4.1 as its version.
This should be fixed soon.

On Fri, Nov 27, 2020, 6:13 AM Arnout Engelen <notifications@github.com>
wrote:

> Looks like ats2 has been upgraded to 0.4.1 since in 8a3ae55
> <https://github.com/NixOS/nixpkgs/commit/8a3ae55970e339faf8c9d126c37bcac1c71899f2>
> .
>
> darwin is still not added as a platform, though - perhaps it would be best
> to close this PR and open a new one for that?
>
> —
> You are receiving this because your review was requested.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/89283#issuecomment-734783353>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAG7XDWYOMJHR2HSV6OESMLSR6CW5ANCNFSM4NPOHTTA>
> .
>
