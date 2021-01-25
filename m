From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [20.09] tomb: 2.7 -> 2.9
Date: Mon, 25 Jan 2021 22:17:36 +0000
Message-ID: <110769.c767150022@nixpkgs.nixlore.dev>
In-Reply-To: <110769@nixpkgs.nixlore.dev>
References: <110769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110769#issuecomment-767150022
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are various pinentry programs that can be used during runtime. I recommend backporting this security fix then later figuring out runtime pinentry in a separate PR to nixpkgs master
