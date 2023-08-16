From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/influxdb2: add provisioning and nixos tests
Date: Wed, 16 Aug 2023 10:08:49 +0000
Message-ID: <249502.c1680328422@nixpkgs.nixlore.dev>
In-Reply-To: <249502@nixpkgs.nixlore.dev>
References: <249502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249502#issuecomment-1680328422
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In summary, @NickCao was asking whether the setup script can be simplified (and thus was split to this separate PR):
> Overall I like the idea of declarative setup, but the implementation looks overly complicated. Can we first get the part that can be done with influx setup in and figure out better ways to do the rest?

I'm currently not seeing how this could be made simpler, but I am open for suggestions.
