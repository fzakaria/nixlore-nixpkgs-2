From: "nothingmuch" <nothingmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: 92.0.4515.159 -> 93.0.4577.82
Date: Mon, 20 Sep 2021 02:34:50 +0000
Message-ID: <138520.c922602456@nixpkgs.nixlore.dev>
In-Reply-To: <138520@nixpkgs.nixlore.dev>
References: <138520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138520#issuecomment-922602456
X-GitHub-Login: nothingmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Tested f8b837c808490644bc7de35108a2212c22c8b262 with `nix-build . -A ungoogled-chromium` and then running `/nix/store/zjycl63w243zdfrzil5qwqi6dwcqh120-ungoogled-chromium-93.0.4577.82/bin/chromium`, everything seems to work normally.
