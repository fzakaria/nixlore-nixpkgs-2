From: "GKasparov" <GKasparov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] picom-next: init at vNext
Date: Wed, 03 Nov 2021 20:36:37 +0000
Message-ID: <142171.c959990807@nixpkgs.nixlore.dev>
In-Reply-To: <142171@nixpkgs.nixlore.dev>
References: <142171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142171#issuecomment-959990807
X-GitHub-Login: GKasparov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this is more something for a local overlay and does not need to be included in nixpkgs.

Like thiago, I know there are ways that users locally can install picom from the next branch but the dual_kawase blur feature and the patches in the next branch are really significant and the features and wanted, so why not automate the process for people seeking it by adding the package?
