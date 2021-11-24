From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: add an option for reloading systemd services after renewal
Date: Wed, 24 Nov 2021 21:19:34 +0000
Message-ID: <140743.r815382343@nixpkgs.nixlore.dev>
In-Reply-To: <140743@nixpkgs.nixlore.dev>
References: <140743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140743#pullrequestreview-815382343
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm good with this. Given the major use case of the postRun scripts is just reloading services, it does make sense to do a light addition like this. Thanks!

Reviewed-by: m1cr0man <m1cr0man@users.noreply.github.com>
