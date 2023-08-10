From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protobuf3: 21.12 -> 23.4
Date: Thu, 10 Aug 2023 06:33:56 +0000
Message-ID: <244539.c1672637327@nixpkgs.nixlore.dev>
In-Reply-To: <244539@nixpkgs.nixlore.dev>
References: <244539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244539#issuecomment-1672637327
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @NickCao, do you have a preference on what to do?

Let's bump to the version in `next`, `protobufc` is depended by a handful of important packages and we cannot leave it broken.
