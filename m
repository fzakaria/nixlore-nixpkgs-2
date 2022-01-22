From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] key: 2.6.3 -> 2.10.0
Date: Sat, 22 Jan 2022 13:41:03 +0000
Message-ID: <155897.c1019270222@nixpkgs.nixlore.dev>
In-Reply-To: <155897@nixpkgs.nixlore.dev>
References: <155897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155897#issuecomment-1019270222
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another attempt: one of the developers told me that the user's home directory has to be writable for the tests to work..

Edit: it'll be much simpler to just disable tests on darwin..
