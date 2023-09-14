From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: remove mention of X11 license variant
Date: Thu, 14 Sep 2023 14:30:13 +0000
Message-ID: <255081.c1719567925@nixpkgs.nixlore.dev>
In-Reply-To: <255081@nixpkgs.nixlore.dev>
References: <255081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255081#issuecomment-1719567925
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh it seems you introduced the "permissive MIT/X11 license" formulation in 92179785b60d9fd9e67ac5301e78b892b1b7a0c7, but the [X11 clause](https://github.com/NixOS/nixpkgs/blob/92179785b60d9fd9e67ac5301e78b892b1b7a0c7/COPYING) is not present in the license (it had a [different addition](https://github.com/NixOS/nixpkgs/blob/92179785b60d9fd9e67ac5301e78b892b1b7a0c7/COPYING), but that doesn't seem related to the X11 clause). Was this an oversight, and do you agree with removing reference to X11?

/cc @alyssais as per @roberth's suggestion
