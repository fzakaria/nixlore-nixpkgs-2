From: "musfay" <musfay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtscrcpy: init at 1.7.0
Date: Wed, 28 Jul 2021 07:40:07 +0000
Message-ID: <131674.r716677370@nixpkgs.nixlore.dev>
In-Reply-To: <131674@nixpkgs.nixlore.dev>
References: <131674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131674#pullrequestreview-716677370
X-GitHub-Login: musfay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Missing callPackage, you should call the package with `libsForQt5.callPackage`
