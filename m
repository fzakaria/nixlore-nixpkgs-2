From: "dacioromero" <dacioromero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wezterm: add vulkan-loader to library path
Date: Sun, 26 Feb 2023 21:49:59 +0000
Message-ID: <218410.c1445476423@nixpkgs.nixlore.dev>
In-Reply-To: <218410@nixpkgs.nixlore.dev>
References: <218410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218410#issuecomment-1445476423
X-GitHub-Login: dacioromero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kiskae I hadn't used patchelf before, but I did think that could be the case. I just added a commit that uses it instead and it works!
