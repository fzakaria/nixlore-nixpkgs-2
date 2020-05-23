From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-go: fix executable name
Date: Sat, 23 May 2020 15:01:37 +0000
Message-ID: <88610.c633071237@nixpkgs.nixlore.dev>
In-Reply-To: <88610@nixpkgs.nixlore.dev>
References: <88610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88610#issuecomment-633071237
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is it not already named like this by the upstream build system? Or is this a convention made up by us?

Ah, I see - it's documented in https://github.com/NixOS/nixpkgs/issues/88567. In that case, please add an explanation to the commit message, so people can see why this happened just by looking at the git history.
