From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix nvidia vulkan steam
Date: Mon, 28 Feb 2022 18:01:22 +0000
Message-ID: <161576.c1054519026@nixpkgs.nixlore.dev>
In-Reply-To: <161576@nixpkgs.nixlore.dev>
References: <161576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161576#issuecomment-1054519026
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice! I like that this does not set `VK_ICD_FILENAMES` anymore (and thus allows to overwrite it when starting steam) :)
