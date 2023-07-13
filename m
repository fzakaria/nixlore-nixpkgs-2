From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodehun: init at 3.0.2
Date: Thu, 13 Jul 2023 16:31:35 +0000
Message-ID: <243027.c1634547646@nixpkgs.nixlore.dev>
In-Reply-To: <243027@nixpkgs.nixlore.dev>
References: <243027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243027#issuecomment-1634547646
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am able to build it on Darwin if I run `npm update nan`, copy the updated `packages-lock.json` over the upstream one, and make sure the the `npmDepsHash` is updated accordingly.
