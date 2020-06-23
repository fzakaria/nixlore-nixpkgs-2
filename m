From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests/taskserver: fix gnutls invocation
Date: Tue, 23 Jun 2020 08:43:29 +0000
Message-ID: <90718.c648000545@nixpkgs.nixlore.dev>
In-Reply-To: <90718@nixpkgs.nixlore.dev>
References: <90718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90718#issuecomment-648000545
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Eeeesh, this is very unfortunate. I guess until we get an answer from upstream it's fine to use this workaround for now.

Luckily this is the only test using gnutls-cli.
