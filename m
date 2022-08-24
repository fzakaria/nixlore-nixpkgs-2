From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apr: fix cross compile
Date: Wed, 24 Aug 2022 07:02:22 +0000
Message-ID: <188116.c1225284018@nixpkgs.nixlore.dev>
In-Reply-To: <188116@nixpkgs.nixlore.dev>
References: <188116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188116#issuecomment-1225284018
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's a lot of flags, but if they're needed there's no choice.

Yeah. They are needed unfortunately to get the configure output to match the native build.
