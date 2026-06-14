From: "Sherry1457" <Sherry1457@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kernel: ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PR00._CPC]
Date: Sun, 14 Jun 2026 18:56:23 +0000
Message-ID: <122918.c4702722253@nixpkgs.nixlore.dev>
In-Reply-To: <122918@nixpkgs.nixlore.dev>
References: <122918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122918#issuecomment-4702722253
X-GitHub-Login: Sherry1457
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this bug as well:
[    0.498067] ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PC00.LPCB.Q_EC._STA.ECON], AE_NOT_FOUND (20251212/psargs-332)
[    0.632159] ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PC00.LPCB.Q_EC._STA.ECON], AE_NOT_FOUND (20251212/psargs-332)
[    0.659522] ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PC00.LPCB.Q_EC._STA.ECON], AE_NOT_FOUND (20251212/psargs-332)
[    0.659591] ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PC00.LPCB.Q_EC.ADP1._STA.ECON], AE_NOT_FOUND (20251212/psargs-332)
[    0.659631] ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PC00.LPCB.Q_EC.LID0._STA.ECON], AE_NOT_FOUND (20251212/psargs-332)
[    3.825780] ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PC00.LPCB.Q_EC._STA.ECON], AE_NOT_FOUND (20251212/psargs-332)
[    3.825833] ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PC00.LPCB.Q_EC.ADP1._STA.ECON], AE_NOT_FOUND (20251212/psargs-332)
[    3.825876] ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PC00.LPCB.Q_EC.LID0._STA.ECON], AE_NOT_FOUND (20251212/psargs-332)
[    4.426861] ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PC00.LPCB.Q_EC._STA.ECON], AE_NOT_FOUND (20251212/psargs-332)
[    4.426886] ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PC00.LPCB.Q_EC.ADP1._STA.ECON], AE_NOT_FOUND (20251212/psargs-332)
[    4.426907] ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PC00.LPCB.Q_EC.LID0._STA.ECON], AE_NOT_FOUND (20251212/psargs-332)
[    7.127119] ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PC00.LPCB.Q_EC._STA.ECON], AE_NOT_FOUND (20251212/psargs-332)
[    8.186032] ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PC00.LPCB.Q_EC._STA.ECON], AE_NOT_FOUND (20251212/psargs-332)
[    8.186633] ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PC00.LPCB.Q_EC.ADP1._STA.ECON], AE_NOT_FOUND (20251212/psargs-332)
[    8.186676] ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PC00.LPCB.Q_EC.LID0._STA.ECON], AE_NOT_FOUND (20251212/psargs-332)
