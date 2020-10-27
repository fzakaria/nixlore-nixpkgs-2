From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sequoia: 0.19.0 -> 0.20.0
Date: Tue, 27 Oct 2020 05:41:18 +0000
Message-ID: <101753.c716997307@nixpkgs.nixlore.dev>
In-Reply-To: <101753@nixpkgs.nixlore.dev>
References: <101753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101753#issuecomment-716997307
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you mind checking whether we can drop `llvmPackages_10` from buildInputs along with `LIBCLANG_PATH`?
