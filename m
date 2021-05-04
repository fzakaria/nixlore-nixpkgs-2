From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] audacity: 2.4.2 -> 3.0.2
Date: Tue, 04 May 2021 03:51:59 +0000
Message-ID: <121623.c831667411@nixpkgs.nixlore.dev>
In-Reply-To: <121623@nixpkgs.nixlore.dev>
References: <121623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121623#issuecomment-831667411
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alternative is to override `src` to point to the audacity "fork" instead of adding the patches. Less error prone.
