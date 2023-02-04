From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireplumber: assert hsphfpd to be disabled
Date: Sat, 04 Feb 2023 15:01:05 +0000
Message-ID: <206042.c1416775329@nixpkgs.nixlore.dev>
In-Reply-To: <206042@nixpkgs.nixlore.dev>
References: <206042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206042#issuecomment-1416775329
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I just had an idea. Maybe we should add an option, like `services.wireplumber.enableExperimentalBluetoothFeatures`? That way it's discoverable.
