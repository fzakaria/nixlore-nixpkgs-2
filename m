From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] autoPatchelfHook: optimize performance; better error handling
Date: Sat, 09 Jan 2021 09:07:17 +0000
Message-ID: <101142.c757120132@nixpkgs.nixlore.dev>
In-Reply-To: <101142@nixpkgs.nixlore.dev>
References: <101142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101142#issuecomment-757120132
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien: Thought about this already, but I still don't like the notion of "owner" in this regard (which to me would imply BDFL) and I only want to be notified. However, since the alternative would be to rely on everyone to do a `git shortlog` (or similar) and `ofborg` doesn't recognise setup hooks, I think I'm going for the codeowners file :-/
