From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to update modified time on files in docker image
Date: Wed, 19 Oct 2022 20:14:05 +0000
Message-ID: <196804.c1284522264@nixpkgs.nixlore.dev>
In-Reply-To: <196804@nixpkgs.nixlore.dev>
References: <196804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196804#issuecomment-1284522264
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix hardcodes a specific time to files in the nix store to be reproducible. That cannot be turned off.
