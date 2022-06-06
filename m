From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages: add meta.mainProgram to many packages
Date: Mon, 06 Jun 2022 10:47:17 +0000
Message-ID: <172413.r996445866@nixpkgs.nixlore.dev>
In-Reply-To: <172413@nixpkgs.nixlore.dev>
References: <172413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172413#pullrequestreview-996445866
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks sensible to me, but also not familiar with implications of adding `mainProgram`. Are there tests that check if `mainProgram` resolves/executes somewhere?
