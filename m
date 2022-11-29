From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linx-server: init at unstable-2021-12-24
Date: Tue, 29 Nov 2022 01:04:55 +0000
Message-ID: <202978.c1329942711@nixpkgs.nixlore.dev>
In-Reply-To: <202978@nixpkgs.nixlore.dev>
References: <202978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202978#issuecomment-1329942711
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that was my thought too, but it breaks with `go test` in the shell too

EDIT: if you would rather, I can patch out this test, but it does seem broken.
