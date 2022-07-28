From: "tlaurion" <tlaurion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] powerpc64*: use --with-long-double-format=ieee
Date: Thu, 28 Jul 2022 19:32:09 +0000
Message-ID: <170215.c1198550582@nixpkgs.nixlore.dev>
In-Reply-To: <170215@nixpkgs.nixlore.dev>
References: <170215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170215#issuecomment-1198550582
X-GitHub-Login: tlaurion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The main reason I haven't tried coreboot on my powerpc64le machines yet is how awkward it is to develop -- or even experiment with -- bootloaders without an Arctic Tern.

@amjoseph-nixpkgs : firmware images can be tested without flashing from OpenBMC on Talos II:
https://docs.dasharo.com/variants/talos_2/installation-manual/#testing-firmware-images-without-flashing
