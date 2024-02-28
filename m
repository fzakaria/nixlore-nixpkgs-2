From: "SaltyKitkat" <SaltyKitkat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autoUpgrade: kexec or ksplice
Date: Wed, 28 Feb 2024 04:44:27 +0000
Message-ID: <199000.c1968219856@nixpkgs.nixlore.dev>
In-Reply-To: <199000@nixpkgs.nixlore.dev>
References: <199000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199000#issuecomment-1968219856
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we can try make `system.autoUpgrade.allowReboot` support false, "reboot", and "kexec"?
