From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] use latest protobuf (3.12), remove overrides where possible
Date: Thu, 25 Jun 2020 07:00:07 +0000
Message-ID: <91446.r437217017@nixpkgs.nixlore.dev>
In-Reply-To: <91446@nixpkgs.nixlore.dev>
References: <91446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91446#pullrequestreview-437217017
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It seems the override is not needed anymore for monero. Just tested and monero{,-gui} builds and runs fine.

Reviewed-by: rnhmjoj <rnhmjoj@users.noreply.github.com>
