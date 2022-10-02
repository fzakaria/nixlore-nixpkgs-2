From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailcap: update mime types
Date: Sun, 02 Oct 2022 17:53:56 +0000
Message-ID: <188537.r1127675067@nixpkgs.nixlore.dev>
In-Reply-To: <188537@nixpkgs.nixlore.dev>
References: <188537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188537#pullrequestreview-1127675067
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`mailcap` reports the "official" MIME types as registered to IANA.
Adding unofficial associations by patching mailcap is not the way to go.
