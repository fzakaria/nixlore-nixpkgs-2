From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release: disable darwin bootstrapped stdenv test
Date: Tue, 17 Nov 2020 17:45:12 +0000
Message-ID: <104013.r532630377@nixpkgs.nixlore.dev>
In-Reply-To: <104013@nixpkgs.nixlore.dev>
References: <104013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104013#pullrequestreview-532630377
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

For now it's more important to get 11.0 support out. With how much the libSystem approach changed now it's better to clean things up a bit instead of making both cases work.

Reviewed-by: LnL7 <LnL7@users.noreply.github.com>
