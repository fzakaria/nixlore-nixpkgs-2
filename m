From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slim libc on all platforms
Date: Tue, 11 May 2021 01:33:51 +0000
Message-ID: <122416.c837610586@nixpkgs.nixlore.dev>
In-Reply-To: <122416@nixpkgs.nixlore.dev>
References: <122416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122416#issuecomment-837610586
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien I wonder if adding libiconv to stdenv would break exotic cross targets such as Knuth's MMIX (and maybe others).
