From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathjax-node-cli: init at 1.0.1
Date: Sat, 21 Oct 2023 23:15:49 +0000
Message-ID: <205864.c1773943424@nixpkgs.nixlore.dev>
In-Reply-To: <205864@nixpkgs.nixlore.dev>
References: <205864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205864#issuecomment-1773943424
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please ask upstream to add a lock file and use `buildNpmPackage` instead. See #229475.
