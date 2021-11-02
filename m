From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] firefox: 93.0 -> 94.0; firefox-esr-91: 91.2.0 -> 91.3.0; firefox-esr-78: drop; thunderbird-78: drop
Date: Tue, 02 Nov 2021 17:45:12 +0000
Message-ID: <144219.c957983926@nixpkgs.nixlore.dev>
In-Reply-To: <144219@nixpkgs.nixlore.dev>
References: <144219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144219#issuecomment-957983926
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 144219` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- home-assistant
- python38Packages.sunpy
- python39Packages.sunpy

  24 packages built:

- adoptopenjdk-icedtea-web
- apacheHttpdPackages.mod_auth_mellon (apacheHttpdPackages_2_4.mod_auth_mellon)
- firefox-esr-unwrapped (firefox-esr-91-unwrapped ,firefoxPackages.firefox-esr-91)
- xulrunner (firefox-unwrapped)
- gnucash
- kmymoney
- lasso
- lexicon
- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- powerdns-admin
- python38Packages.pysaml2
- python38Packages.python3-saml
- python38Packages.total-connect-client
- python38Packages.xmlsec
- python38Packages.zeep
- python39Packages.pysaml2
- python39Packages.python3-saml
- python39Packages.total-connect-client
- python39Packages.xmlsec
- python39Packages.zeep
- slimerjs
- thunderbird-unwrapped (thunderbirdPackages.thunderbird)
- xmlsec
