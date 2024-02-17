From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.vllm: init at 0.3.1
Date: Sat, 17 Feb 2024 12:25:23 +0000
Message-ID: <250927.c1950038462@nixpkgs.nixlore.dev>
In-Reply-To: <250927@nixpkgs.nixlore.dev>
References: <250927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250927#issuecomment-1950038462
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The variable is now called PYTORCH_ROCM_ARCH:
https://github.com/vllm-project/vllm/blob/v0.3.1/setup.py#L131-L149
