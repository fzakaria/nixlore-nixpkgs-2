From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oomd: monitor some slices by default
Date: Fri, 14 Apr 2023 05:54:30 +0000
Message-ID: <225747.c1507959079@nixpkgs.nixlore.dev>
In-Reply-To: <225747@nixpkgs.nixlore.dev>
References: <225747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225747#issuecomment-1507959079
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can vouch for Plasma doing the right thing here, but I'm not sure if we should make this conditional on a desktop being _enabled_, and we can't really know if it's _actually running_.
