From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.vllm: init at 0.3.1
Date: Sat, 17 Feb 2024 12:46:33 +0000
Message-ID: <250927.rc1493331285@nixpkgs.nixlore.dev>
In-Reply-To: <250927.rc1493329405@nixpkgs.nixlore.dev>
References: <250927@nixpkgs.nixlore.dev> <250927.rc1493329405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250927#discussion_r1493331285
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix

I think it was fixed for 0.3.1 release, and the build should not require that much ram anymore: https://github.com/vllm-project/vllm/pull/2632
