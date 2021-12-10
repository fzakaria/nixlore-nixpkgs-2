From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild failing: attribute 'baseModules' missing
Date: Fri, 10 Dec 2021 11:58:41 +0000
Message-ID: <148343.c990912207@nixpkgs.nixlore.dev>
In-Reply-To: <148343@nixpkgs.nixlore.dev>
References: <148343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148343#issuecomment-990912207
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lucc Thanks for the report! Looks like that was a small mistake in #148315, I opened https://github.com/NixOS/nixpkgs/pull/150045 to fix it
