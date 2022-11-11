From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen: 0.59.2 -> 0.61.0
Date: Fri, 11 Nov 2022 09:46:57 +0000
Message-ID: <196496.c1311468792@nixpkgs.nixlore.dev>
In-Reply-To: <196496@nixpkgs.nixlore.dev>
References: <196496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196496#issuecomment-1311468792
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've retargetted this to staging-next since it depends on https://github.com/NixOS/nixpkgs/pull/200587 to actually work.  (So that people discovering bindgen is broken on master don't mistakenly blame this change.)
