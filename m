From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel_4 fails to build on aarch64-darwin
Date: Fri, 12 Nov 2021 06:56:18 +0000
Message-ID: <134758.c966869078@nixpkgs.nixlore.dev>
In-Reply-To: <134758@nixpkgs.nixlore.dev>
References: <134758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134758#issuecomment-966869078
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Split out the Monterey build failure out in a separate issue: https://github.com/NixOS/nixpkgs/issues/145590
Note the issue is unrelated to `aarch64-darwin`, I can reproduce it on `x86_64-darwin`.
