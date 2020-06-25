From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] use latest protobuf (3.12), remove overrides where possible
Date: Thu, 25 Jun 2020 09:23:44 +0000
Message-ID: <91446.c649417721@nixpkgs.nixlore.dev>
In-Reply-To: <91446@nixpkgs.nixlore.dev>
References: <91446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91446#issuecomment-649417721
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can remove changes to these packages from this PR and will extract them to a separate PR.

Please do so. Home Assistant is quite fragile when it comes to its dependencies' versions.
