From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] texlive: split outputs & spring cleaning
Date: Tue, 29 Aug 2023 14:13:26 +0000
Message-ID: <252012.c1697526612@nixpkgs.nixlore.dev>
In-Reply-To: <252012@nixpkgs.nixlore.dev>
References: <252012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252012#issuecomment-1697526612
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have slipped in some quality of life improvements (the list of the packages is at the top in legible form under `core{,Big}Packages` and is used to filter out the non-core packages from `tlpdb` – so I can disable asymptote again without rebuilding `core`).
