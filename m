From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix installer updates shell profiles for the wrong user
Date: Wed, 31 Aug 2022 01:58:29 +0000
Message-ID: <189043.c1232360077@nixpkgs.nixlore.dev>
In-Reply-To: <189043@nixpkgs.nixlore.dev>
References: <189043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189043#issuecomment-1232360077
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this error message is in Nix itself, so this issue should probably get transferred there by someone with the power. The message was added fairly recently: https://github.com/NixOS/nix/pull/6880

Perhaps @virusdave has a sense of what may be going on here, and whether it implies the PR is or isn't working as intended?
