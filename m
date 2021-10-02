From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireshark on MacOS
Date: Sat, 02 Oct 2021 15:00:10 +0000
Message-ID: <103944.c932766304@nixpkgs.nixlore.dev>
In-Reply-To: <103944@nixpkgs.nixlore.dev>
References: <103944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103944#issuecomment-932766304
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the way to go here is open a PR with the fix about the awk expression, then test and check the error.
If you want to open a PR, I'm happy to test, post the error and we can discuss the fixes possible on the PR.
I think there where quite some updates since this issue, so that's why the dependency proposed need to be checked again (snappy and zstd).
I don't know at all how it works, I wanted to test today. I'm hoping the errors will be clear enough.
