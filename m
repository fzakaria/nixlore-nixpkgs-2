From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unifont: 13.0.01 -> 13.0.04
Date: Wed, 25 Nov 2020 18:56:02 +0000
Message-ID: <104921.c733892743@nixpkgs.nixlore.dev>
In-Reply-To: <104921@nixpkgs.nixlore.dev>
References: <104921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104921#issuecomment-733892743
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The dependency to libfaketime seems unnecessary.

It's not strictly necessary but it makes the build deterministic.
