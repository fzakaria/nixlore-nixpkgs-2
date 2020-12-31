From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems/platforms: treat missing cpu version as generic pcBase
Date: Thu, 31 Dec 2020 18:51:49 +0000
Message-ID: <107999.c753026213@nixpkgs.nixlore.dev>
In-Reply-To: <107999@nixpkgs.nixlore.dev>
References: <107999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107999#issuecomment-753026213
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks good to me. I was skeptical when I read https://github.com/NixOS/nixpkgs/commit/40e7be11c8098d11217786d106462e958e1d8718#commitcomment-45533391, but assuming these specific devices i not "proper" anyways, and just something I did for back compat. Ideally that list should only do the "generic" machines anwyays.

Thanks for fixing.
