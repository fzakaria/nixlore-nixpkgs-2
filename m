From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iio: mention iio-sensor-proxy in option description
Date: Fri, 23 Jul 2021 01:09:03 +0000
Message-ID: <131151.c885335694@nixpkgs.nixlore.dev>
In-Reply-To: <131151@nixpkgs.nixlore.dev>
References: <131151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131151#issuecomment-885335694
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/131151/checks?check_run_id=3139631386 is failing due to:

    The nixos-* and nixpkgs-* branches are pushed to by the channel release script and should not be merged into directly.

    Please target the equivalent release-* branch or master instead.

In https://github.com/NixOS/nixpkgs/pull/131151#event-5058742239 I have tried that but the CI job isn't reflecting that change.
