From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.maxminddb: fix build on Darwin
Date: Tue, 18 Jul 2023 09:44:48 +0000
Message-ID: <244063.c1639894488@nixpkgs.nixlore.dev>
In-Reply-To: <244063@nixpkgs.nixlore.dev>
References: <244063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244063#issuecomment-1639894488
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build python3Packages.maxminddb python3Packages.maxminddb.passthru.tests
