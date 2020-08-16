From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: run ExecStartPost as an unprivileged user
Date: Sun, 16 Aug 2020 10:43:26 +0000
Message-ID: <95294.c674510474@nixpkgs.nixlore.dev>
In-Reply-To: <95294@nixpkgs.nixlore.dev>
References: <95294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95294#issuecomment-674510474
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM. I don't currently have any postgres deployments outside of my gitlab server and for that the gitlab test should suffice.

@GrahamcOfBorg test gitlab
