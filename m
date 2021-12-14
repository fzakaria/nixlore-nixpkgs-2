From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireplumber: init, add NixOS module
Date: Tue, 14 Dec 2021 07:06:49 +0000
Message-ID: <150548.c993221560@nixpkgs.nixlore.dev>
In-Reply-To: <150548@nixpkgs.nixlore.dev>
References: <150548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150548#issuecomment-993221560
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, added split outputs. `bin` and `out` can't really split because of a dep cycle.
