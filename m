From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python310Packages.jupyterlab: 3.6.3 -> 4.0.3
Date: Fri, 28 Jul 2023 15:55:18 +0000
Message-ID: <244209.c1655923765@nixpkgs.nixlore.dev>
In-Reply-To: <244209@nixpkgs.nixlore.dev>
References: <244209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244209#issuecomment-1655923765
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok, I might not be interpreting nixpkgs-review output correctly, but anyway here is what I got about tensorflow

Probably tensorflow isn't rebuilt by this PR. But k-diffusion is and fails because tensorflow does.
