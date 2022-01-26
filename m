From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: make home group-readable
Date: Wed, 26 Jan 2022 12:25:39 +0000
Message-ID: <156845.c1022151669@nixpkgs.nixlore.dev>
In-Reply-To: <156845@nixpkgs.nixlore.dev>
References: <156845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156845#issuecomment-1022151669
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe you can remove `createHome` as well. This option isn't good for service users, as you mention.
