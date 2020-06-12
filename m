From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.mathcomp: 1.11.0
Date: Fri, 12 Jun 2020 11:10:40 +0000
Message-ID: <90158.c643215029@nixpkgs.nixlore.dev>
In-Reply-To: <90158@nixpkgs.nixlore.dev>
References: <90158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90158#issuecomment-643215029
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why isn’t 1.11.0 the default version for mathcomp?

There are some major backward incompatibilities in there + we did not release odd-order and four-color for 1.11.0 yet. I thought I will not give it priority until at least those two packages are out.
