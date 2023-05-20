From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] release: cache all insecure packages except the worse ones
Date: Sat, 20 May 2023 14:29:27 +0000
Message-ID: <233028.r1435412515@nixpkgs.nixlore.dev>
In-Reply-To: <233028@nixpkgs.nixlore.dev>
References: <233028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233028#pullrequestreview-1435412515
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I like this. The cost to Hydra seems very small compared to the number of potential users, and if you're still going to shoot yourself in the foot even after explicitly being warned, you hopefully know what you're doing so we can make your life less painful.

Reviewed-by: K900 <K900@users.noreply.github.com>
