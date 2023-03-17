From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doas: refactor config generation
Date: Fri, 17 Mar 2023 14:26:31 +0000
Message-ID: <221632.c1473926470@nixpkgs.nixlore.dev>
In-Reply-To: <221632@nixpkgs.nixlore.dev>
References: <221632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221632#issuecomment-1473926470
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you think it's a good idea, @cole-h, I would also like to add the options `wheelAllowPersist`, `wheelSetEnv`, and `wheelKeepEnv` so that one doesn't have two lines for `wheel` in the final config. I realise that's probably the OCD within me talking, but still. ^_^
