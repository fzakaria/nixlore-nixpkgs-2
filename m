From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] php interpreter: bumps
Date: Thu, 05 Jan 2023 11:41:55 +0000
Message-ID: <208928.c1372112137@nixpkgs.nixlore.dev>
In-Reply-To: <208928@nixpkgs.nixlore.dev>
References: <208928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208928#issuecomment-1372112137
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build php80 php81 php82

As said, those tests seems to be flaky so I try to re-eval them. For a future PR maybe we should skip some or all of the tests that tend to be problematic like this.
