From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libresolv: fix build on aarch64-darwin
Date: Tue, 04 Jan 2022 13:55:34 +0000
Message-ID: <147453.c1004831333@nixpkgs.nixlore.dev>
In-Reply-To: <147453@nixpkgs.nixlore.dev>
References: <147453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147453#issuecomment-1004831333
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the PR based on the feedback and added a comment explaining the `configdHeaders` override. `nixpkgs-review` is building on aarch64-darwin now.
