From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netdata: Disable PrivateTmp setting for Netdata service
Date: Sun, 20 Jun 2021 20:35:35 +0000
Message-ID: <127382.c864608487@nixpkgs.nixlore.dev>
In-Reply-To: <127382@nixpkgs.nixlore.dev>
References: <127382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127382#issuecomment-864608487
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it not be better to patch it so it uses /run?
