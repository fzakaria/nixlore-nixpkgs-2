From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch-lightning: add missing torchmetrics dependency
Date: Fri, 13 May 2022 19:27:31 +0000
Message-ID: <172300.c1126375659@nixpkgs.nixlore.dev>
In-Reply-To: <172300@nixpkgs.nixlore.dev>
References: <172300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172300#issuecomment-1126375659
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it's `pytorch` failing on `aarch64-darwin` thinking

We should mark that as broken if the fix takes longer than 5 minutes.
