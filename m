From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headphones: 0.6.0-beta.5 -> 0.6.0
Date: Mon, 14 Nov 2022 07:33:54 +0000
Message-ID: <200987.c1313214234@nixpkgs.nixlore.dev>
In-Reply-To: <200987@nixpkgs.nixlore.dev>
References: <200987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200987#issuecomment-1313214234
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the data is user-app specific data then I would suggest a dot-folder inside the user's home folder as default. This way it would work also for nix users under other OS than NixOS.
