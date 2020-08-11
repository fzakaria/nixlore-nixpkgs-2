From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows: add build action
Date: Tue, 11 Aug 2020 03:31:32 +0000
Message-ID: <94658.c671703937@nixpkgs.nixlore.dev>
In-Reply-To: <94658@nixpkgs.nixlore.dev>
References: <94658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94658#issuecomment-671703937
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the goal? Isn't ofborg sufficient? I'd hate to add yet another CI system that can break.

The bus factor of our current CI is also too low: https://github.com/NixOS/ofborg/pull/527#issuecomment-671678861
