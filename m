From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs-unstable fails on Hydra because of `mariadb`
Date: Thu, 11 Jun 2020 12:38:04 +0000
Message-ID: <90134.c642616158@nixpkgs.nixlore.dev>
In-Reply-To: <90134@nixpkgs.nixlore.dev>
References: <90134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90134#issuecomment-642616158
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably caused by a1ec0288122ab8e1ebcf800a0c4fadcf51c87414, Darwin doesn't have .so 's right? cc @Izorkin
