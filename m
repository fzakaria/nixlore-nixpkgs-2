From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chezmoi: 2.7.4 -> 2.9.0
Date: Mon, 29 Nov 2021 13:26:50 +0000
Message-ID: <147829.c981633825@nixpkgs.nixlore.dev>
In-Reply-To: <147829@nixpkgs.nixlore.dev>
References: <147829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147829#issuecomment-981633825
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please also update `sha256` and `vendorSha256`, otherwise it will simply use the old source to build.
