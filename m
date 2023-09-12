From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.aws-cdk: 2.92.0 -> 2.95.1
Date: Tue, 12 Sep 2023 16:47:14 +0000
Message-ID: <254720.r1622707539@nixpkgs.nixlore.dev>
In-Reply-To: <254720@nixpkgs.nixlore.dev>
References: <254720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254720#pullrequestreview-1622707539
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we repacke aws-cdk using `fetchYarnDeps` instead? See #229475.
