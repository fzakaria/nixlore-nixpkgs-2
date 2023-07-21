From: "xrelkd" <xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlx-cli: install shell completions and drop `openssl`
Date: Fri, 21 Jul 2023 14:03:45 +0000
Message-ID: <244607.c1645643138@nixpkgs.nixlore.dev>
In-Reply-To: <244607@nixpkgs.nixlore.dev>
References: <244607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244607#issuecomment-1645643138
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @greizgh, @fd, I just dropped the `openssl` from dependencies and applied `rustls` feature. Thanks for the review.
