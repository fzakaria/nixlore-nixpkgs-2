From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mariadb: init at 1.0.9
Date: Sat, 11 Dec 2021 09:19:03 +0000
Message-ID: <150004.r829514186@nixpkgs.nixlore.dev>
In-Reply-To: <150004@nixpkgs.nixlore.dev>
References: <150004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150004#pullrequestreview-829514186
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a directory with [tests](https://github.com/mariadb-corporation/mariadb-connector-python/tree/master/testing/test). Could you please check if we could run the test (perhaps requires to switch to `fetchFromGitHub`)?
