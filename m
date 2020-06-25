From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] use latest protobuf (3.12), remove overrides where possible
Date: Thu, 25 Jun 2020 10:18:33 +0000
Message-ID: <91446.c649449673@nixpkgs.nixlore.dev>
In-Reply-To: <91446@nixpkgs.nixlore.dev>
References: <91446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91446#issuecomment-649449673
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please do so. Home Assistant is quite fragile when it comes to its dependencies' versions.

OK, removed changes to Home Assistant and its dependencies from this PR. We can discuss this in one of the subsequent PRs.
