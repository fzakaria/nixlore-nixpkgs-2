From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disable tpm-crb on riscv64
Date: Tue, 24 Jan 2023 20:31:41 +0000
Message-ID: <212268.c1402603063@nixpkgs.nixlore.dev>
In-Reply-To: <212268@nixpkgs.nixlore.dev>
References: <212268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212268#issuecomment-1402603063
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is acpi not an x86 thing?

It can be used on [ARM Servers](https://docs.kernel.org/arm64/arm-acpi.html), [Raspberry Pi's](https://lore.kernel.org/all/20211201182339.GG1220664@bill-the-cat/T/) and in the future probably with [RISC-V Servers](https://lpc.events/event/11/contributions/1099/attachments/781/1602/LPC_2021_ACPI_RISCV_Sunil.pdf) as well.
