From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: fix 6.4-rc1 build
Date: Sun, 14 May 2023 13:14:53 +0000
Message-ID: <230744.c1546898234@nixpkgs.nixlore.dev>
In-Reply-To: <230744@nixpkgs.nixlore.dev>
References: <230744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230744#issuecomment-1546898234
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_DCN was actually renamed to _FP, so I think we should still be setting it.  see: #231845
