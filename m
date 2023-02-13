From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311.pkgs.asynctest: disable
Date: Mon, 13 Feb 2023 17:19:09 +0000
Message-ID: <216168.c1428340234@nixpkgs.nixlore.dev>
In-Reply-To: <216168@nixpkgs.nixlore.dev>
References: <216168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216168#issuecomment-1428340234
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently approx. 40 modules are still using `asynctest`.
