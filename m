From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd.tmpfiles: add structured attrs
Date: Mon, 28 Sep 2020 21:16:23 +0000
Message-ID: <97702.c700285837@nixpkgs.nixlore.dev>
In-Reply-To: <97702@nixpkgs.nixlore.dev>
References: <97702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97702#issuecomment-700285837
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But isn't the attribute's name, of the directory, has to be unique?

On 29 September 2020 0:04:14 GMT+03:00, Silvan Mosberger <notifications@github.com> wrote:
>That could probably be done by specifying the merging policy in the `argument` option. So that both arguments specified are joined together.
>
>--
>You are receiving this because you were mentioned.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/97702#issuecomment-700280380
