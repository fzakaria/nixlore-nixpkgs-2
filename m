From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-{web,desktop}: 1.11.32 -> 1.11.33
Date: Wed, 14 Jun 2023 18:40:03 +0000
Message-ID: <237070.c1591798064@nixpkgs.nixlore.dev>
In-Reply-To: <237070@nixpkgs.nixlore.dev>
References: <237070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237070#issuecomment-1591798064
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I noticed the electron 25 update lead to element crashing on startup when using NIXOS_OZONE_WL=1 with sway on aarch64-linux

Is that what happened to element? I noticed it crashing as of today too with sway on x86_64-linux

Do you know if the issue has to do with our electron/element packaging or should I attempt to debug the issue?
