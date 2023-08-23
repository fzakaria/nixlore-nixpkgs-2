From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clickhouse: `ParquetMetadata` format is missing
Date: Wed, 23 Aug 2023 09:01:27 +0000
Message-ID: <248596.c1689567395@nixpkgs.nixlore.dev>
In-Reply-To: <248596@nixpkgs.nixlore.dev>
References: <248596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248596#issuecomment-1689567395
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's very simple. We are packaging the "lts" releases, while the official one you downloaded is from the "stable" releases channel.

You say this metadata format was added in version 22.4, but the "lts" release branch is still at 22.3.
