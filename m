From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: Don't fail to build when d3d isn't built
Date: Fri, 30 Apr 2021 11:27:49 +0000
Message-ID: <121139.c830029663@nixpkgs.nixlore.dev>
In-Reply-To: <121139@nixpkgs.nixlore.dev>
References: <121139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121139#issuecomment-830029663
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to merge this as it fixes a "regression" from https://github.com/NixOS/nixpkgs/commit/acbfd3f7c09e4df7300261d85edf586c8a5028af and it's out of scope of this PR to fix/refactor our `post{Install,Fixup}` mess.
