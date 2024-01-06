From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/monado: init
Date: Sat, 06 Jan 2024 11:17:30 +0000
Message-ID: <245005.c1879641460@nixpkgs.nixlore.dev>
In-Reply-To: <245005@nixpkgs.nixlore.dev>
References: <245005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245005#issuecomment-1879641460
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The security wrapper for `CAP_SYS_NICE` is now configurable. Someone told me that they had issues running Monado with it enabled on an NVIDIA system
