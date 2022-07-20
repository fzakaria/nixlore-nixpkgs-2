From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] midi-trigger: init at 0.0.4
Date: Wed, 20 Jul 2022 19:53:01 +0000
Message-ID: <182015.c1190692430@nixpkgs.nixlore.dev>
In-Reply-To: <182015@nixpkgs.nixlore.dev>
References: <182015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182015#issuecomment-1190692430
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, seeing as this is your code, maybe look into the warnings produced at build time? I see some pretty suspicious FORTIFY_SOURCE messages there.
