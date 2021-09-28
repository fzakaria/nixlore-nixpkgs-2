From: "mainrs" <mainrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: sqlx-cli
Date: Tue, 28 Sep 2021 16:46:17 +0000
Message-ID: <139767.c929400369@nixpkgs.nixlore.dev>
In-Reply-To: <139767@nixpkgs.nixlore.dev>
References: <139767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139767#issuecomment-929400369
X-GitHub-Login: mainrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve missed that, I’ve only looked at the top level of the tools folder (where diesel was located). Is there a way to overwrite the features that the crate uses during compilation? The crate uses feature flags to add/remove support for database backends.
