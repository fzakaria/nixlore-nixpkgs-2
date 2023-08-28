From: "gmemstr" <gmemstr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] worker-build: 0.0.17 -> 0.0.18
Date: Mon, 28 Aug 2023 19:12:32 +0000
Message-ID: <251932.c1696233099@nixpkgs.nixlore.dev>
In-Reply-To: <251932@nixpkgs.nixlore.dev>
References: <251932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251932#issuecomment-1696233099
X-GitHub-Login: gmemstr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada Ah, found it - was missing a newline at the end of the committed Cargo.lock file so it didn't match 1:1. Fixed!
