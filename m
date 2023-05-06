From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] realesrgan-ncnn-vulkan: drop redundant libgcc dependency
Date: Sat, 06 May 2023 18:34:29 +0000
Message-ID: <230305.c1537198562@nixpkgs.nixlore.dev>
In-Reply-To: <230305@nixpkgs.nixlore.dev>
References: <230305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230305#issuecomment-1537198562
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, but Hydra won't pick it up without that. Nor the changed paths by ofborg-eval on GitHub (so nixpkgs-review on non x86_64-linux platforms), or NixOS Search.
