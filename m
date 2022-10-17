From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreshRSS greader API failing
Date: Mon, 17 Oct 2022 20:26:28 +0000
Message-ID: <196307.c1281450922@nixpkgs.nixlore.dev>
In-Reply-To: <196307@nixpkgs.nixlore.dev>
References: <196307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196307#issuecomment-1281450922
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems to me like:
https://github.com/FreshRSS/FreshRSS/issues/3741
improved via
https://github.com/FreshRSS/FreshRSS/pull/3934

So if we stick to: https://github.com/FreshRSS/FreshRSS/blob/edge/docs/en/admins/10_ServerConfig.md#nginx-configuration this should be solved.
