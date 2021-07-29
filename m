From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] convos: 6.24 -> 6.26
Date: Thu, 29 Jul 2021 12:13:49 +0000
Message-ID: <130833.c889066425@nixpkgs.nixlore.dev>
In-Reply-To: <130833@nixpkgs.nixlore.dev>
References: <130833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130833#issuecomment-889066425
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you look into the failing test?

Thx for checking. It was a runtime dependency check that failed for `perlPackages.LinkEmbedder`
