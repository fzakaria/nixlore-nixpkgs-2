From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 21.11 Feature Freeze
Date: Fri, 08 Oct 2021 18:52:53 +0000
Message-ID: <140168.c939049753@nixpkgs.nixlore.dev>
In-Reply-To: <140168@nixpkgs.nixlore.dev>
References: <140168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140168#issuecomment-939049753
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That will be tough with x86_64-darwin being slow on Hydra as it is now.

Do you know more about the situation here? I opened this https://github.com/NixOS/nixos-org-configurations/issues/182 but it's probably relevant to point out here as well. The slowdown is extending into trunk and delaying channel updates so at this point it may affect even non-darwin release progress.
