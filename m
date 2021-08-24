From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blas: fix library id on darwin
Date: Tue, 24 Aug 2021 20:23:00 +0000
Message-ID: <135493.r737652837@nixpkgs.nixlore.dev>
In-Reply-To: <135493@nixpkgs.nixlore.dev>
References: <135493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135493#pullrequestreview-737652837
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Assuming -id should be a full path, this seems fine. I can't get a clear answer on it, but it sounds like full path is safer.

Reviewed-by: matthewbauer <matthewbauer@users.noreply.github.com>
