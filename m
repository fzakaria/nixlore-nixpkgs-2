From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.etils: enable tests
Date: Thu, 18 Aug 2022 02:30:36 +0000
Message-ID: <186690.c1218927455@nixpkgs.nixlore.dev>
In-Reply-To: <186690@nixpkgs.nixlore.dev>
References: <186690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186690#issuecomment-1218927455
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like etils is still marked as broken thanks to `cctools-port-949.0.1` being marked broken (full trace). Perhaps this has been fixed on a later master commit we could rebase onto?
