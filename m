From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgx-sdk: fix linking issues with tests
Date: Tue, 13 Dec 2022 13:12:09 +0000
Message-ID: <205789.c1348514271@nixpkgs.nixlore.dev>
In-Reply-To: <205789@nixpkgs.nixlore.dev>
References: <205789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205789#issuecomment-1348514271
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Waiting for ofborg and think it's good to merge.

@RaitoBezarius The aarch64-darwin tests are still queued, but given that the sgx-sdk is limited to `x86_64-linux`, it should be inconsequential.
