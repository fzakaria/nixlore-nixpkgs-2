From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 246 -> 246.4
Date: Sun, 13 Sep 2020 11:31:17 +0000
Message-ID: <97658.c691659570@nixpkgs.nixlore.dev>
In-Reply-To: <97658@nixpkgs.nixlore.dev>
References: <97658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97658#issuecomment-691659570
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This unfortunately also includes https://github.com/systemd/systemd-stable/commit/d0f0f048ec86be122d9fa41ad50a15d97e629bbe, and I'm not sure if there's any fallout - see https://github.com/systemd/systemd/pull/17009#issuecomment-691659488.

I'd prefer to tackle 246.5 as a follow-up, and merge this in first.
