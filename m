From: "Church-" <Church-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/step-ca: Declarative step-ca service
Date: Tue, 23 Feb 2021 18:18:04 +0000
Message-ID: <112322.c784409269@nixpkgs.nixlore.dev>
In-Reply-To: <112322@nixpkgs.nixlore.dev>
References: <112322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112322#issuecomment-784409269
X-GitHub-Login: Church-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Church- Do you mean for the renewal-service? If yes - I think this should be done in a separate pull request.

Yep exactly, was just wondering if it made sense to make this a sub service to step-ca. I think it does given it's intrinsically linked. I'll work up a seperate PR for it.
