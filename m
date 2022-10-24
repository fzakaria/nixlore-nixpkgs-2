From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-llvm-cov: init at 0.5.0
Date: Mon, 24 Oct 2022 02:31:28 +0000
Message-ID: <197453.c1288327966@nixpkgs.nixlore.dev>
In-Reply-To: <197453@nixpkgs.nixlore.dev>
References: <197453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197453#issuecomment-1288327966
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: refactoring this to use `fetchCrate` instead of `fetchFromGithub` causes the tests to stop working.
