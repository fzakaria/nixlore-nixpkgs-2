From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] linuxKernel.kernels: update
Date: Sun, 14 May 2023 06:32:25 +0000
Message-ID: <231352.c1546820366@nixpkgs.nixlore.dev>
In-Reply-To: <231352@nixpkgs.nixlore.dev>
References: <231352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231352#issuecomment-1546820366
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverting https://github.com/torvalds/linux/commit/40882deb83c29d8df4470d4e5e7f137b6acf7ad1 which is the only NFS-related change did not help.
