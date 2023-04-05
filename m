From: "calavera" <calavera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-lambda: from 0.13.0 to 0.18.1
Date: Wed, 05 Apr 2023 15:52:18 +0000
Message-ID: <224814.r1373221877@nixpkgs.nixlore.dev>
In-Reply-To: <224814@nixpkgs.nixlore.dev>
References: <224814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224814#pullrequestreview-1373221877
X-GitHub-Login: calavera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can you remove `cargo-watch` from the dependencies? It's not necessary anymore.
