From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vulkan-tools: enable support for Darwin
Date: Mon, 23 May 2022 12:29:16 +0000
Message-ID: <169379.c1134613635@nixpkgs.nixlore.dev>
In-Reply-To: <169379@nixpkgs.nixlore.dev>
References: <169379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169379#issuecomment-1134613635
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 169379` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- ddnet
- google-amber
- libplacebo
- wgpu-utils

  4 packages built:

- ncnn
- realesrgan-ncnn-vulkan
- vulkan-loader
- vulkan-tools
