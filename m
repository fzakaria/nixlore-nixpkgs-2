From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2_efi: fix cross-compilation
Date: Wed, 21 Apr 2021 19:28:57 +0000
Message-ID: <119711.r641450982@nixpkgs.nixlore.dev>
In-Reply-To: <119711@nixpkgs.nixlore.dev>
References: <119711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119711#pullrequestreview-641450982
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I have a WIP fix currently building, but this is just a bit incomplete. It's not building the font files. So building the iso image does not work yet.

(There's also another fix needed for the iso image, which I'll send as a separate PR)
