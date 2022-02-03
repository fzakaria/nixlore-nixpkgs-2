From: "tim-tx" <tim-tx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dendrite: 0.5.1 -> 0.6.5
Date: Thu, 03 Feb 2022 21:41:18 +0000
Message-ID: <157923.c1029428055@nixpkgs.nixlore.dev>
In-Reply-To: <157923@nixpkgs.nixlore.dev>
References: <157923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157923#issuecomment-1029428055
X-GitHub-Login: tim-tx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still needs work. I think it would be better to just force use of postgres. Dendrite devs suggest sqlite is just for quick test setups

EDIT: Defaults are set to sqlite DBs. Leaving it this way for simplicity.
