From: "samuel-f" <samuel-f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia Card (Optimus) is sometimes not available
Date: Sat, 16 Apr 2022 21:30:44 +0000
Message-ID: <164158.c1100757676@nixpkgs.nixlore.dev>
In-Reply-To: <164158@nixpkgs.nixlore.dev>
References: <164158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164158#issuecomment-1100757676
X-GitHub-Login: samuel-f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enabling `hardware.nvidia.nvidiaPersistenced` as suggested in #98942 seems to work.
