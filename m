From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: generate flake.nix alongside configuration.nix
Date: Fri, 02 Sep 2022 13:16:03 +0000
Message-ID: <189048.c1235493861@nixpkgs.nixlore.dev>
In-Reply-To: <189048@nixpkgs.nixlore.dev>
References: <189048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189048#issuecomment-1235493861
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @roberth `nixosTests.installer` covers it pretty well. Why would it need user testing? Look at how simple the flake is.

Testing is not the same as validation by users.

Speaking of, the new logic needs a test case.
The manual also needs to be updated.
