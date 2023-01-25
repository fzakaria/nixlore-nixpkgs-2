From: "jpetrucciani" <jpetrucciani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lox: init at 0.11.0
Date: Wed, 25 Jan 2023 21:50:52 +0000
Message-ID: <208653.c1404272616@nixpkgs.nixlore.dev>
In-Reply-To: <208653@nixpkgs.nixlore.dev>
References: <208653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208653#issuecomment-1404272616
X-GitHub-Login: jpetrucciani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has switched `checkInputs` to `nativeCheckInputs` to satisfy the recent tree-wide change (#206742)!
