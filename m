From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Elixir configuration settings format
Date: Mon, 28 Feb 2022 16:38:55 +0000
Message-ID: <119049.c1054444896@nixpkgs.nixlore.dev>
In-Reply-To: <119049@nixpkgs.nixlore.dev>
References: <119049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119049#issuecomment-1054444896
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you mean having a configuration reader built in Elixir that de-serialize into the proper structure, i.e. choosing between tuple or list and map or keyword list?

Yeah something like that. It feels this choice is really irrelevant to Nix. But if that's not possible then I guess we can't do that
