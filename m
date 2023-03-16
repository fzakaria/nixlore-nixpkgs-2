From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube3d: 5.4.4 -> 5.4.8
Date: Thu, 16 Mar 2023 20:33:19 +0000
Message-ID: <219825.c1472701903@nixpkgs.nixlore.dev>
In-Reply-To: <219825@nixpkgs.nixlore.dev>
References: <219825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219825#issuecomment-1472701903
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Added back a k3sVersion since the fallback value is really old

I don't have much context because I don't use this.
Doesn't it work with current k3s version?
If it does, why not `k3s.version`?
Where (at source level) comes from the correct k3s version to be used?
