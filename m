From: "MaxHearnden" <MaxHearnden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.llvm-ffi: set LLVM
Date: Mon, 24 Apr 2023 09:44:02 +0000
Message-ID: <227424.c1519758827@nixpkgs.nixlore.dev>
In-Reply-To: <227424@nixpkgs.nixlore.dev>
References: <227424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227424#issuecomment-1519758827
X-GitHub-Login: MaxHearnden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have simplified it to only using llvm 13 although pinning on llvm 12 would ensure that it doesn't break when llvm-ffi updates to llvm 14
