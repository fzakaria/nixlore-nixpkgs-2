From: "LDprg" <LDprg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hardware.nvidia.powerManagement.enable causing system suspend not to work
Date: Sat, 29 Jun 2024 08:16:49 +0000
Message-ID: <254614.c2198043864@nixpkgs.nixlore.dev>
In-Reply-To: <254614@nixpkgs.nixlore.dev>
References: <254614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254614#issuecomment-2198043864
X-GitHub-Login: LDprg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pwaller Try with and without the open nvidia kernel drivers. They should have fixed the open ones (afaik) with the 555 driver.
