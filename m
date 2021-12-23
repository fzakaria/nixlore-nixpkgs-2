From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/minidlna: convert to structural settings
Date: Thu, 23 Dec 2021 20:48:43 +0000
Message-ID: <131261.c1000517558@nixpkgs.nixlore.dev>
In-Reply-To: <131261@nixpkgs.nixlore.dev>
References: <131261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131261#issuecomment-1000517558
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Random question, why is `services.minidlna.openFirewall` false by default?
At least on my setup, right now minidlna doesn't work if I don't manually open the ports.
Is it for security reasons?
