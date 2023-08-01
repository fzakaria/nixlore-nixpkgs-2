From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openexr_3: 3.1.7 -> 3.1.9
Date: Tue, 01 Aug 2023 05:28:03 +0000
Message-ID: <239064.c1659590795@nixpkgs.nixlore.dev>
In-Reply-To: <239064@nixpkgs.nixlore.dev>
References: <239064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239064#issuecomment-1659590795
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's worse, aarch64-linux tests [got broken](https://hydra.nixos.org/build/229944978/log/tail) by this update and there seems to be no fix yet:
https://github.com/AcademySoftwareFoundation/openexr/issues/1460#issuecomment-1646975404
