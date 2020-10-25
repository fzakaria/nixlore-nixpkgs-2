From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-cbindgen: 0.14.4 -> 0.15.0
Date: Sun, 25 Oct 2020 16:02:58 +0000
Message-ID: <101326.c716170906@nixpkgs.nixlore.dev>
In-Reply-To: <101326@nixpkgs.nixlore.dev>
References: <101326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101326#issuecomment-716170906
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In a few cases we were lucky on Hydra, getting it scheduled to "wendy" machine where it succeeds, e.g. https://hydra.nixos.org/build/128742086#tabs-buildsteps ... but over long term the current rate of failure doesn't seem sustainable.
