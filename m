From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.66.0 -> 1.66.1
Date: Sat, 14 Jan 2023 17:16:35 +0000
Message-ID: <210139.c1382860981@nixpkgs.nixlore.dev>
In-Reply-To: <210139@nixpkgs.nixlore.dev>
References: <210139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210139#issuecomment-1382860981
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't recall.  I also saw some rust packages regressing in this iteration (merged a while ago), but I didn't even try to isolate that rustc update was the trigger.  Examples: https://hydra.nixos.org/build/205119286 https://hydra.nixos.org/build/205185861 https://hydra.nixos.org/build/205174981
