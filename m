From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wrappers: require argc to be at least one
Date: Wed, 26 Jan 2022 13:57:55 +0000
Message-ID: <156822.c1022221460@nixpkgs.nixlore.dev>
In-Reply-To: <156822@nixpkgs.nixlore.dev>
References: <156822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156822#issuecomment-1022221460
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Created new assert macro that doesn't look at `NDEBUG`.
