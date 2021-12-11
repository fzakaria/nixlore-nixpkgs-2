From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flannel: 0.13.0 -> 0.15.1
Date: Sat, 11 Dec 2021 15:16:56 +0000
Message-ID: <149437.c991678781@nixpkgs.nixlore.dev>
In-Reply-To: <149437@nixpkgs.nixlore.dev>
References: <149437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149437#issuecomment-991678781
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested this update in [my toy project](https://github.com/justinas/nixos-ha-kubernetes). Simple things like ping or curl across pods in different nodes seem to work fine. I do not have any production-grade K8s clusters to test on.
