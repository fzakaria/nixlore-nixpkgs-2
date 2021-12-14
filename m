From: "nuxeh" <nuxeh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] url-bot-rs: init at 0.3.1; nixos/url-bot-rs: init
Date: Tue, 14 Dec 2021 20:21:40 +0000
Message-ID: <105315.c993949571@nixpkgs.nixlore.dev>
In-Reply-To: <105315@nixpkgs.nixlore.dev>
References: <105315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105315#issuecomment-993949571
X-GitHub-Login: nuxeh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt 0.3.2 hasn't changed, it's just outstanding stuff that hasn't had a release yet. But indeed, have noticed this too, I think it is intermittent. Perhaps something about the port it uses in the test.

I have multi configs in nuxeh/url-bot-rs#420 (!) which appears to work, just having a final look over it, and still some tests to sort out, but I think this could be the basis of a new version.
