From: "emberdart" <emberdart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pico-sdk is missing tinyusb submodule
Date: Tue, 20 Dec 2022 18:43:52 +0000
Message-ID: <175297.c1359977824@nixpkgs.nixlore.dev>
In-Reply-To: <175297@nixpkgs.nixlore.dev>
References: <175297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175297#issuecomment-1359977824
X-GitHub-Login: emberdart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to just do a simple import of pico-sdk but it said that since the submodules weren't included, it wouldn't do the Pico W examples, because of the lack of the support driver. Is this meant to happen or do I override at that point?
