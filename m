From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] egl-wayland: 1.1.7 -> 1.1.9
Date: Fri, 19 Nov 2021 16:14:28 +0000
Message-ID: <138180.c974208019@nixpkgs.nixlore.dev>
In-Reply-To: <138180@nixpkgs.nixlore.dev>
References: <138180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138180#issuecomment-974208019
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only outstanding concern is @fabianhjr's comment above about the 495 series now being required, and so not working for older nvidia hardware.

That was posted as a question and quoted and it is unclear if more recent patch releases of 470 for example can work with egl-wayland-1.1.9; In particular it would be great if someone could test: 

- 470.86 | November 10, 2021
- 460.91.03 | July 20, 2021
