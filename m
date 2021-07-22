From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Thu, 22 Jul 2021 06:43:24 +0000
Message-ID: <130380.c884689971@nixpkgs.nixlore.dev>
In-Reply-To: <130380@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#issuecomment-884689971
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bobby285271 thanks a lot for your work! :sparkles:

The nixos logo is not centered in the circle. Not sure if there is anything we can do.

It should use the `PRETTY_NAME` from `/etc/os-release` for the version. It would be best to fix this upstream.

![Screenshot from 2021-07-22 08-16-04](https://user-images.githubusercontent.com/91113/126596934-be31da0c-f428-4711-a49b-f87eda487c94.png)

Settings app crash when click Universal Access.

The other programs seem to work (at least open).

So in a VM it looks good.
