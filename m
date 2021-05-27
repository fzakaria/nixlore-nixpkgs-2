From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Thu, 27 May 2021 12:38:52 +0000
Message-ID: <124435.c849598835@nixpkgs.nixlore.dev>
In-Reply-To: <124435@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#issuecomment-849598835
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since there seems to be some reservations about adding conduit to nixpkgs in the state it is now. What would you think about adding it but marking the package as broken with a mention of the federation warning? That would allow me to remove some complexity from the module and explain that this is not production ready software yet at the same time.
