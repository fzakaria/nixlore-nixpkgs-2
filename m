From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] arrow-cpp: 7.0.0 -> 8.0.0
Date: Sun, 08 May 2022 13:26:45 +0000
Message-ID: <171874.c1120419077@nixpkgs.nixlore.dev>
In-Reply-To: <171874@nixpkgs.nixlore.dev>
References: <171874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171874#issuecomment-1120419077
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle I just pushed a few fixes that should 1) disable the plasma store on darwin and 2) bring in the apache-beam upstream patch that fixes the failing tests.

I'll run `nixpkgs-review` here shortly.
