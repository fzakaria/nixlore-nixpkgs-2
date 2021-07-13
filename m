From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages.hierarchy-builder: 1.0.0 -> 1.1.0
Date: Tue, 13 Jul 2021 11:47:57 +0000
Message-ID: <130023.c879019365@nixpkgs.nixlore.dev>
In-Reply-To: <130023@nixpkgs.nixlore.dev>
References: <130023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130023#issuecomment-879019365
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @CohenCyril how do you want the constraint to be? I think it should be based on the version of hierarchy-builder since mathcomp-analysis 0.3.9 doesn't work with hierarchy-builder 1.0.0

Please keep the constraint as they are, just do not remove unused revisions.
