From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosh: build with latest protobuf
Date: Sat, 16 Sep 2023 01:16:44 +0000
Message-ID: <255384.c1722092131@nixpkgs.nixlore.dev>
In-Reply-To: <255384@nixpkgs.nixlore.dev>
References: <255384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255384#issuecomment-1722092131
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check the CXXFLAGS there's a std thing, try removing it

was added in 9d59281c61a48adffa8d3de8c5aac89efb753b55
