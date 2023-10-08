From: "tx00100xt" <tx00100xt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SeriousSamClassic-VK (run Serious Sam Classic game with Vulkan support)
Date: Sun, 08 Oct 2023 22:20:06 +0000
Message-ID: <189623.c1752176878@nixpkgs.nixlore.dev>
In-Reply-To: <189623@nixpkgs.nixlore.dev>
References: <189623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189623#issuecomment-1752176878
X-GitHub-Login: tx00100xt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Have a look at https://github.com/NixOS/nixpkgs/pull/249156, this is for SeriousSamClassic but the vulkan version builds similarly.
>
Yes. I just added vulkan-loader and vulkan-headers
[serioussam-vk.tar.gz](https://github.com/NixOS/nixpkgs/files/12841893/serioussam-vk.tar.gz)
Everything works on a virtual machine:
![Снимок экрана в 2023-10-09 01-10-55](https://github.com/NixOS/nixpkgs/assets/105300480/ea8da0c9-5aea-4c82-a8b6-8fbcdfe8c908)
![Снимок экрана в 2023-10-09 01-10-26](https://github.com/NixOS/nixpkgs/assets/105300480/49a51bdf-a310-4444-884f-48bd61b09fa5)
