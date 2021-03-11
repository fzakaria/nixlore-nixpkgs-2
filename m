From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sage dependency updates
Date: Thu, 11 Mar 2021 13:07:05 +0000
Message-ID: <114881.c796722459@nixpkgs.nixlore.dev>
In-Reply-To: <114881@nixpkgs.nixlore.dev>
References: <114881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114881#issuecomment-796722459
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@omasanori You're welcome! Thanks for the review. I'll make another PR updating `cypari2`, `eclib` `pari` (all of which will require adding some sort of patching) and `cysignals` (which will allow us to remove a patch) as soon as upstream finishes up the pari upgrade.
