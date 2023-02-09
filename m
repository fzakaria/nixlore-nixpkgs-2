From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.opcache: remove flaky test on darwin
Date: Thu, 09 Feb 2023 22:31:53 +0000
Message-ID: <215539.c1424925318@nixpkgs.nixlore.dev>
In-Reply-To: <215539@nixpkgs.nixlore.dev>
References: <215539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215539#issuecomment-1424925318
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot, I do not have a darwin system.

I saw you comment in https://github.com/NixOS/nixpkgs/pull/215004#pullrequestreview-1292107041 and I think you are correct. These system specific tricks are not easy to follow 😓 . I removed the changes that were made.
