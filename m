From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [21.11] hostapd/wpa_supplicant: SAE/EAP-pwd side-channel attack update 2
Date: Mon, 17 Jan 2022 13:27:52 +0000
Message-ID: <155268.c1014540122@nixpkgs.nixlore.dev>
In-Reply-To: <155268@nixpkgs.nixlore.dev>
References: <155268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155268#issuecomment-1014540122
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nit: Is there a particular reason to choose `fetchurl` over `fetchpatch` here?
