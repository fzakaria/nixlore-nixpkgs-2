From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Init harec and hare
Date: Wed, 27 Apr 2022 14:08:54 +0000
Message-ID: <170569.c1111050153@nixpkgs.nixlore.dev>
In-Reply-To: <170569@nixpkgs.nixlore.dev>
References: <170569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170569#issuecomment-1111050153
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure why aarch64-darwin is pending as it is not even supported in the first place. '^^

It's pending because the first thing it'll do is check whether it's supported, but it has to be started first.
