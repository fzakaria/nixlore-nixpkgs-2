From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-01-21
Date: Thu, 26 Jan 2023 08:15:07 +0000
Message-ID: <211923.c1404674469@nixpkgs.nixlore.dev>
In-Reply-To: <211923@nixpkgs.nixlore.dev>
References: <211923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211923#issuecomment-1404674469
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [ ] `uboot*` exploded. (bisected to #210004)
  https://hydra.nixos.org/eval/1789657?filter=uboot&compare=1789649
  
EDIT: perhaps I'll just keep adding for a while?
- [ ] `llvmPackages_rocm` (some members) regressed
  https://hydra.nixos.org/eval/1789755?filter=rocm&compare=1789747#tabs-now-fail
