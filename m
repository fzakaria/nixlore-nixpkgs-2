From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: llvmPackages_17
Date: Mon, 02 Oct 2023 17:10:20 +0000
Message-ID: <257654.c1743426471@nixpkgs.nixlore.dev>
In-Reply-To: <257654@nixpkgs.nixlore.dev>
References: <257654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257654#issuecomment-1743426471
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I'll keep that in mind. Didn't realize there was a llvm git package, I only copied the stuff from llvm 16 to make 17 and after removing a couple patches, it seems to be working so far (compiler-rt built, clang just finished). There will probably have to be some patch changes but so far, things are working.
