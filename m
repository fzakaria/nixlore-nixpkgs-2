From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-apcupsd-exporter: new module
Date: Thu, 11 Jun 2020 13:21:11 +0000
Message-ID: <90077.c642643675@nixpkgs.nixlore.dev>
In-Reply-To: <90077@nixpkgs.nixlore.dev>
References: <90077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90077#issuecomment-642643675
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdlayher PR looks good to me.
GrahamcOfBorg doesn't actually run all exporter tests but you can request a specific test to be run as follows:
@GrahamcOfBorg test prometheus-exporters.apcupsd
