From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] localproxy: use protobuf3_21
Date: Thu, 28 Sep 2023 12:57:14 +0000
Message-ID: <256427.c1739112372@nixpkgs.nixlore.dev>
In-Reply-To: <256427@nixpkgs.nixlore.dev>
References: <256427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256427#issuecomment-1739112372
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3.21 is the last minor version of C++ 3.x runtime. See https://protobuf.dev/news/2022-08-03/.
By the way, protobuf has switched to new [versioning policy](https://protobuf.dev/news/2022-05-06/) after 3.20.
