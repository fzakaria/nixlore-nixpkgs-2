From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 5 support
Date: Tue, 19 Nov 2024 23:11:28 +0000
Message-ID: <260754.c2486936491@nixpkgs.nixlore.dev>
In-Reply-To: <260754@nixpkgs.nixlore.dev>
References: <260754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-2486936491
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Daholli Yes, that is the aforementioned UEFI Menu. The odd thing here is, that i had to boot the NixOS Image in ACPI Mode (because of NixOS's upstream kernel). In the live-environment you only have network access via wifi. After nixos-install with the vendor kernel from the flake, one is supposed to switch from "ACPI" to "Device Tree" for the next boot.

I haven't seen this screen even once, across multiple sd-cards, so I cannot even run the live image in ACPI mode,
maybe this has to do with me having the 8GB version compared to this showing the 4GB ram version? It is just so confusing
