From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-04-05
Date: Thu, 06 Apr 2023 20:38:35 +0000
Message-ID: <224806.c1499595451@nixpkgs.nixlore.dev>
In-Reply-To: <224806@nixpkgs.nixlore.dev>
References: <224806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224806#issuecomment-1499595451
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> libplacebo is [borked with vulkan-sdk upgrade](https://github.com/NixOS/nixpkgs/pull/224485#issuecomment-1497066254) fix is on the way in [#224795 (comment)](https://github.com/NixOS/nixpkgs/pull/224795#issuecomment-1499578953). But, should it target staging-next instead?

I think it can even go into master directly, it triggers less than 100 builds.
