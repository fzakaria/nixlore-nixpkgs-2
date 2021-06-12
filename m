From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin xz is broken in unstable
Date: Sat, 12 Jun 2021 07:09:47 +0000
Message-ID: <126617.c860012503@nixpkgs.nixlore.dev>
In-Reply-To: <126617@nixpkgs.nixlore.dev>
References: <126617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126617#issuecomment-860012503
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the next bootstrap tools will depend on https://github.com/NixOS/nixpkgs/pull/126411 so it's somewhat expected that the stdenv test fails. I missed that build when testing.
