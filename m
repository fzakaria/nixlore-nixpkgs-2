From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.apache-beam: relax protobuf dependency to fix build
Date: Wed, 26 Oct 2022 08:15:29 +0000
Message-ID: <197651.c1291662985@nixpkgs.nixlore.dev>
In-Reply-To: <197651@nixpkgs.nixlore.dev>
References: <197651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197651#issuecomment-1291662985
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also odd: the error message says `ERROR: No matching distribution found for protobuf<4,>=3.12.2` but the current protobuf version is 3.21.6, so it's not clear why it's failing...

Related https://github.com/NixOS/nixpkgs/pull/194351#issuecomment-1268180521
