From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-iam-authenticator: 0.4.0 -> 0.5.2
Date: Tue, 09 Feb 2021 19:21:47 +0000
Message-ID: <109015.c776179877@nixpkgs.nixlore.dev>
In-Reply-To: <109015@nixpkgs.nixlore.dev>
References: <109015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109015#issuecomment-776179877
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ivankovnatsky no worries I pushed https://github.com/NixOS/nixpkgs/commit/ab987e26d5d5cfc860ba576fd66e47f30acb8314 to fix it. The version variable used to be called differently in version 0.5.2 as you can see [here](https://github.com/kubernetes-sigs/aws-iam-authenticator/blob/292b9b82df69b87af962b92485b254d9f4b10f00/.goreleaser.yaml#L16).
