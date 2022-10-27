From: "subterfugue" <subterfugue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwarfs: 0.6.1 -> 0.6.2
Date: Thu, 27 Oct 2022 19:10:16 +0000
Message-ID: <197592.c1293952535@nixpkgs.nixlore.dev>
In-Reply-To: <197592@nixpkgs.nixlore.dev>
References: <197592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197592#issuecomment-1293952535
X-GitHub-Login: subterfugue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pardon, but I'm not quite sure what the issue here is that's blocking the merge. Is it just aarch64-linux not building? If so, the architecture could be changed to just x86 for now if it's too difficult to make it work for aarch64. Later, a merge request to add support for aarch64-linux could be created, or maybe even right after this one.
