From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osu-lazer: 2022.1101.0 -> 2022.1228.0
Date: Wed, 28 Dec 2022 19:55:07 +0000
Message-ID: <208019.c1366883782@nixpkgs.nixlore.dev>
In-Reply-To: <208019@nixpkgs.nixlore.dev>
References: <208019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208019#issuecomment-1366883782
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you please check if this works on 22.11 or 23.05, optionally removing the dotnet-sdk and dotnet-runtime lines that are no longer needed?

Checked and works fine. The `dotnet-sdk` and `dotnet-runtime` will not be needed.
