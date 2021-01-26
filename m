From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Assertion failed: (request.expectedETag == res.etag)
Date: Tue, 26 Jan 2021 09:22:24 +0000
Message-ID: <110734.c767413334@nixpkgs.nixlore.dev>
In-Reply-To: <110734@nixpkgs.nixlore.dev>
References: <110734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110734#issuecomment-767413334
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cole-h while this has been fixed in `nix`, it still affects `nixpkgs` as the package version has not been bumped yet. So I wouldn't exactly call this a duplicate.
