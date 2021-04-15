From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wpa_supplicant: allow both imperative and declarative networks
Date: Thu, 15 Apr 2021 16:32:13 +0000
Message-ID: <113716.c820566501@nixpkgs.nixlore.dev>
In-Reply-To: <113716@nixpkgs.nixlore.dev>
References: <113716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113716#issuecomment-820566501
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks great! Have you seen [this](https://github.com/NixOS/nixpkgs/pull/113716#discussion_r598826542)?

What about naming the option as something like `allowImperativeNetworks` or `allowAuxiliaryImperativeNetworks`?
Because declarative networks are allowed regardless of the setting. :eyes:
