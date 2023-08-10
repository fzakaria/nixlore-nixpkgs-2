From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protobuf3: 21.12 -> 23.4
Date: Thu, 10 Aug 2023 06:19:58 +0000
Message-ID: <244539.c1672622794@nixpkgs.nixlore.dev>
In-Reply-To: <244539@nixpkgs.nixlore.dev>
References: <244539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244539#issuecomment-1672622794
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

protobuf-c is broken and it looks like they haven't released a version that supports 22.x or 23.x yet. I did find https://github.com/protobuf-c/protobuf-c/pull/673, which indicates support should be present in their `next` branch. 

@NickCao, do you have a preference on what to do?
