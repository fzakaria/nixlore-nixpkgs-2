From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] pythonPackages: removes Python2 broken packages
Date: Fri, 22 Oct 2021 13:56:12 +0000
Message-ID: <141794.c949655455@nixpkgs.nixlore.dev>
In-Reply-To: <141794@nixpkgs.nixlore.dev>
References: <141794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141794#issuecomment-949655455
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This what? Can you be more specific?

This pull request: it would be good to have a release note saying all broken Python 2 packages have been removed. 

> This PR is affecting broken packages mostly.
> wxPython was renamed but all occurrences were accounted and fixed

Any package being removed or renamed needs an alias: https://nixos.org/manual/nixpkgs/stable/#steps-to-remove-a-package-from-nixpkgs
