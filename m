From: "ethorsoe" <ethorsoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot-252 loading initrd renders some systems unbootable with "Error preparing initrd: Bad Buffer Size" (suspected broken EFI implementation)
Date: Fri, 21 Apr 2023 11:53:17 +0000
Message-ID: <227431.c1517708437@nixpkgs.nixlore.dev>
In-Reply-To: <227431@nixpkgs.nixlore.dev>
References: <227431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227431#issuecomment-1517708437
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken system details
```
[    0.000000] efi: EFI v2.80 by American Megatrends
[    0.000000] efi: ACPI=0xa8d99000 ACPI 2.0=0xa8d99014 SMBIOS=0xa9b23000 SMBIOS 3.0=0xa9b22000 MEMATTR=0x9ff25018 ESRT=0xa25d2998 RNG=0xa8913018 INITRD=0x9ff3ec18 
[    0.000000] SMBIOS 3.3.0 present.
[    0.000000] DMI: Supermicro Super Server/H12DSi-N6, BIOS 2.3 10/21/2021
```
