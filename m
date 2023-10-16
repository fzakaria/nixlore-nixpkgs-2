From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.getExe': check arguments
Date: Mon, 16 Oct 2023 22:57:16 +0000
Message-ID: <260971.c1765396127@nixpkgs.nixlore.dev>
In-Reply-To: <260971@nixpkgs.nixlore.dev>
References: <260971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260971#issuecomment-1765396127
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lib.assertMsg` seemed a little nicer than a bunch of `if else`'s
also added a test
