From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [proposal] split up `cudatoolkit` package into its constituent pieces
Date: Thu, 07 Apr 2022 22:41:11 +0000
Message-ID: <163704.c1092275236@nixpkgs.nixlore.dev>
In-Reply-To: <163704@nixpkgs.nixlore.dev>
References: <163704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163704#issuecomment-1092275236
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The corresponding nar file is >2GB which https://github.com/NixOS/nixos-org-configurations/issues/207

Once we get everyone off of `cudaPackages.cudatoolkit` and switched over to using the redist packages that issue ought to be resolved IIUC.
