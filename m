From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] popcorntime: fix desktop launcher item
Date: Thu, 11 May 2023 11:02:36 +0000
Message-ID: <201657.c1543788127@nixpkgs.nixlore.dev>
In-Reply-To: <201657@nixpkgs.nixlore.dev>
References: <201657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201657#issuecomment-1543788127
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@onny thank you for clarrifying

hopefully this helps other people as well

according to github

![image](https://github.com/NixOS/nixpkgs/assets/12160/7f52ae04-50ed-4579-92c2-939da0577168)

but indeed if you look at git,

tig 7dbb6f304895153b373677b7e21841b94dc3e897


this PR was squashed and pushed to master without merge commit


I am not sure whats the official opinion, but I would prefer to have explicit merge commits

either way, thank you and all good @onny
