From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network: add gre virtual interfaces
Date: Mon, 06 Dec 2021 21:40:48 +0000
Message-ID: <148637.r824477512@nixpkgs.nixlore.dev>
In-Reply-To: <148637@nixpkgs.nixlore.dev>
References: <148637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148637#pullrequestreview-824477512
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looking good! the test runs with both scripted and networkd setups, but looks like an unrelated change broke the static test. other than that, seems good to me.
