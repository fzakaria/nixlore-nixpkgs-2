From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: add function argument order convention
Date: Thu, 21 Jan 2021 00:06:55 +0000
Message-ID: <110060.c764051755@nixpkgs.nixlore.dev>
In-Reply-To: <110060@nixpkgs.nixlore.dev>
References: <110060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110060#issuecomment-764051755
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is not just a two line change. This impacts everyone that contributes to nixpkgs and if we do not have the right tooling first then this kind of guideline for enforceable at all.


That is okay, writing it down is a good start.

> Right now if I would suggest people to sort their inputs in a PR review I would start a lot of bike sheeting with a lot of people and they would discard my reviews even more.

Well, you don't need to require it. 100% compliance doesn't have to be the goal until it is supported by tooling. It could be a request on new packages, or a suggestion on fixups. There is room for discretion.

@SuperSandro2000, we can't wait for perfect tooling or block improvements in cases where 100% compliance isn't feasible.
