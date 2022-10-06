From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mmtf-cpp: 1.0.0 -> 1.1.0
Date: Thu, 06 Oct 2022 10:27:08 +0000
Message-ID: <194624.c1269766686@nixpkgs.nixlore.dev>
In-Reply-To: <194624@nixpkgs.nixlore.dev>
References: <194624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194624#issuecomment-1269766686
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems to break the only 2 packages that use it. What do you think @sheepforce ?

I have closed https://github.com/NixOS/nixpkgs/pull/194416#event-7516627621 and in https://github.com/NixOS/nixpkgs/pull/194421#event-7517517308 we decided to keep 1.0.0 for the moment as Avogadro2 is incompatible with the update, yet. We can upgrade when Avogadro becomes compatible, hopefully with the next release.
