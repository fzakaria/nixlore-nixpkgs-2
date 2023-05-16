From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libedgetpu: package and provide nixos module
Date: Tue, 16 May 2023 11:27:20 +0000
Message-ID: <188719.c1549481857@nixpkgs.nixlore.dev>
In-Reply-To: <188719@nixpkgs.nixlore.dev>
References: <188719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188719#issuecomment-1549481857
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm looking at libedgetpu at the moment, as a background task. Currently
looking at upgrading tensorflow-lite.

On Tue, 16 May 2023, 12:24 Martin Weinelt, ***@***.***> wrote:

> There are lots of people with Corals (for frigate) and there are no
> indications that Google will stop making them, just supply issues.
>
> Frigate 0.12.0 does support Intel GNA via openvino. But I would surely be
> interested in someone packaging libedgetpu
> <https://github.com/google-coral/libedgetpu> and pycoral
> <https://github.com/google-coral/pycoral>, so we can support that as well.
>
> The frigate PR at #214428 <https://github.com/NixOS/nixpkgs/pull/214428>
> has been coming along nicely and we're finishing up the tests currently.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/188719#issuecomment-1549477959>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/ACTHH2LWY7HXKBZ3BFO4KJ3XGNPW3ANCNFSM5734GSNA>
> .
> You are receiving this because you commented.Message ID:
> ***@***.***>
>
