From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix: 2.13.3 -> 2.15.1
Date: Tue, 23 May 2023 15:51:45 +0000
Message-ID: <233439.c1559716392@nixpkgs.nixlore.dev>
In-Reply-To: <233439@nixpkgs.nixlore.dev>
References: <233439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233439#issuecomment-1559716392
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we also check this has no impact breakage on Home-Manager? I have seen that the Home-Manager were really frustrated about the XDG feature. cc @rycee @ncfavier 
If this stuff cannot have any impact disabled, it's fine, but if it does *disabled*, please investigate.
