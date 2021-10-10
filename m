From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos test ref/05 class ify test driver
Date: Sun, 10 Oct 2021 10:21:27 +0000
Message-ID: <126713.c939450920@nixpkgs.nixlore.dev>
In-Reply-To: <126713@nixpkgs.nixlore.dev>
References: <126713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126713#issuecomment-939450920
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, in the first Hydra evaluation (https://hydra.nixos.org/eval/1711541) containing this PR, there are 13 new `x86_64` failing tests. I don't know yet if some these failures are related to this PR: i'm currently running them locally and will check if we are the culprit or not!
