From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode: cleanup closure
Date: Sun, 27 Mar 2022 18:24:33 +0000
Message-ID: <164165.c1079989131@nixpkgs.nixlore.dev>
In-Reply-To: <164165@nixpkgs.nixlore.dev>
References: <164165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164165#issuecomment-1079989131
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Never experienced the `env-vars` issue. Build still works for me.

I can reproduce it only with VSCodium, because it builds on Hydra while VSCode is not I guess
