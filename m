From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] soapyuhd: 0.3.6 -> 0.4.1
Date: Sun, 27 Dec 2020 10:41:14 +0000
Message-ID: <107687.c751451613@nixpkgs.nixlore.dev>
In-Reply-To: <107687@nixpkgs.nixlore.dev>
References: <107687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107687#issuecomment-751451613
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107687` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages built:

- cubicsdr
- gqrx
- gr-ais
- gr-gsm
- gr-osmosdr
- python37Packages.soapysdr-with-plugins
- python38Packages.soapysdr-with-plugins
- python39Packages.soapysdr-with-plugins
- qradiolink
- rtl_433
- sdrangel
- soapysdr-with-plugins
- soapyuhd
- welle-io

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.
