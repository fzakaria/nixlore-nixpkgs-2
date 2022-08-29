From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clightning: 0.11.2 -> 0.12.0
Date: Mon, 29 Aug 2022 11:25:27 +0000
Message-ID: <188701.c1230154865@nixpkgs.nixlore.dev>
In-Reply-To: <188701@nixpkgs.nixlore.dev>
References: <188701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188701#issuecomment-1230154865
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed the rust-related stuff in de2ae287d56322cc8ab53e23563bc840a4ffa1dc so we can update the base package first and we can deal with rust-related build failures later.
