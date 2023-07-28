From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Vulkan 1.3.259 bullshittery
Date: Fri, 28 Jul 2023 21:43:53 +0000
Message-ID: <245954.c1656363068@nixpkgs.nixlore.dev>
In-Reply-To: <245954@nixpkgs.nixlore.dev>
References: <245954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245954#issuecomment-1656363068
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I asked the [Vulkan guys](https://github.com/KhronosGroup/Vulkan-ValidationLayers/issues/6183) where to get the tags from and they told me that the recommended way was fetching the json from the lunar-sdk and using that, as modules not included there may be unstable (as they are not deeply tested).
