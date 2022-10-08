From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lutris: overwatch 2 - Nvidia X Error: Overflow with BadValue (MIT-SHM).
Date: Sat, 08 Oct 2022 20:24:34 +0000
Message-ID: <195126.c1272391874@nixpkgs.nixlore.dev>
In-Reply-To: <195126@nixpkgs.nixlore.dev>
References: <195126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195126#issuecomment-1272391874
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found some comments talking about ICD, nvidia, and vulkan about this. This may be a driver issue of nvidia.

> I know very little about it but one thing I do know it some people  need to also set the ICD loader to use the nvidia.json

Steam related issue about ICD/Nvidia/Vulkan: https://github.com/NixOS/nixpkgs/pull/157907#issuecomment-1042342710
