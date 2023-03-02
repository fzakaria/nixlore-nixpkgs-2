From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monero-gui: 0.18.1.2 -> 0.18.2.0
Date: Thu, 02 Mar 2023 08:32:51 +0000
Message-ID: <219122.c1451485776@nixpkgs.nixlore.dev>
In-Reply-To: <219122@nixpkgs.nixlore.dev>
References: <219122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219122#issuecomment-1451485776
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to update the `monero-cli` package as well: `monero-gui` relies on the sources of `monero-cli` to build some of its components.
