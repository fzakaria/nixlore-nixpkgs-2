From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] nixos/bookstack: fix error message output
Date: Sun, 24 Oct 2021 10:15:57 +0000
Message-ID: <142722.c950297377@nixpkgs.nixlore.dev>
In-Reply-To: <142722@nixpkgs.nixlore.dev>
References: <142722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142722#issuecomment-950297377
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests are failing due to #142728 (which targeted the same branch to `master`), this change itself is trivial and I believe it shouldn't introduce anything that is making the test fail, I will merge this.
