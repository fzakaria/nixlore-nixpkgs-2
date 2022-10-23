From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade default golang to 1.19
Date: Sun, 23 Oct 2022 01:31:53 +0000
Message-ID: <192333.c1287971431@nixpkgs.nixlore.dev>
In-Reply-To: <192333@nixpkgs.nixlore.dev>
References: <192333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192333#issuecomment-1287971431
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rechecked vendor hashes after the staging-next merge, no breakage. As hydra catches up I'll continue fixing/pinning any other breakage from 1.19 that I didn't catch initially.
