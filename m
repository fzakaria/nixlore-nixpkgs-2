From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: native environment
Date: Fri, 15 Jan 2021 00:31:34 +0000
Message-ID: <108947.c760564752@nixpkgs.nixlore.dev>
In-Reply-To: <108947@nixpkgs.nixlore.dev>
References: <108947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108947#issuecomment-760564752
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works mostly fine from my brief testing (both with and without babelfish), except I'm marking this as blocked by https://github.com/bouk/babelfish/issues/6 and https://github.com/bouk/babelfish/issues/8. Once those are resolved and the next version is packaged and merged, this should be good to go.

@ofborg build fish
