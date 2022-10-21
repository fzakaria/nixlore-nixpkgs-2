From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.68.0 -> 1.69.0
Date: Fri, 21 Oct 2022 05:18:47 +0000
Message-ID: <196686.c1286473730@nixpkgs.nixlore.dev>
In-Reply-To: <196686@nixpkgs.nixlore.dev>
References: <196686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196686#issuecomment-1286473730
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should either restore the postPatch or move setuptools-rust to propagatedNativeBuildInputs
