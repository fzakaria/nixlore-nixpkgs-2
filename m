From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma: remove systemdBoot option
Date: Sun, 24 Jul 2022 08:58:10 +0000
Message-ID: <182667.c1193275833@nixpkgs.nixlore.dev>
In-Reply-To: <182667@nixpkgs.nixlore.dev>
References: <182667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182667#issuecomment-1193275833
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if we should remove this or just default it to true, but it looks like upstream isn't too interested in supporting the legacy mode, so maybe we should just rip off the bandaid.
