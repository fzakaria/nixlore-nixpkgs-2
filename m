From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.trelay: init at 22.03.5
Date: Sat, 15 Jul 2023 18:47:07 +0000
Message-ID: <243673.c1636854266@nixpkgs.nixlore.dev>
In-Reply-To: <243673@nixpkgs.nixlore.dev>
References: <243673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243673#issuecomment-1636854266
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross-compilation (`pkgsCross.gnu64.linuxPackages.trelay` on aarch64-linux) fails: https://termbin.com/mvc1
Let me know if you need me to test anything since this requires cross-compiling the entire distro kernel
