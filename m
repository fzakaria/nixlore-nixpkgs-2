From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vaultwarden: Add update script to keep web vault in sync
Date: Wed, 14 Dec 2022 16:32:46 +0000
Message-ID: <205943.c1351736542@nixpkgs.nixlore.dev>
In-Reply-To: <205943@nixpkgs.nixlore.dev>
References: <205943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205943#issuecomment-1351736542
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have 1.26.0 in release-22.11, paired with webvault 2022.6.2. The update of the frontend was stuck because it failed the nixos tests.

https://github.com/NixOS/nixpkgs/pull/206098
