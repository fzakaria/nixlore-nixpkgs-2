From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: disable auditing if it's broken
Date: Sun, 13 Aug 2023 18:46:58 +0000
Message-ID: <230956.c1676434670@nixpkgs.nixlore.dev>
In-Reply-To: <230956@nixpkgs.nixlore.dev>
References: <230956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230956#issuecomment-1676434670
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andresilva looks like this was broken by #227992 instead, #248957 should be able to fix this
