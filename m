From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.virtualbox: Port to python
Date: Sun, 23 Aug 2020 11:59:04 +0000
Message-ID: <94858.r473005328@nixpkgs.nixlore.dev>
In-Reply-To: <94858@nixpkgs.nixlore.dev>
References: <94858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94858#pullrequestreview-473005328
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think this is an excellent first step towards rescuing this important test. We can improve on it later on to make it more reliable.

I'm personally in favor of using the 64-bit / nested KVM options by default, but that can be a different PR.

Reviewed-by: blitz <blitz@users.noreply.github.com>
