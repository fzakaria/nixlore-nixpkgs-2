From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: archive on Darwin embed date
Date: Thu, 06 Jul 2023 07:12:29 +0000
Message-ID: <240014.c1623114024@nixpkgs.nixlore.dev>
In-Reply-To: <240014@nixpkgs.nixlore.dev>
References: <240014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240014#issuecomment-1623114024
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice to know code I wrote 8 years ago is still relevant: https://github.com/facebook/buck/blob/9c7c421e49f4d92d67321f18c6d1cd90974c77c4/src/com/facebook/buck/cxx/toolchain/objectfile/ObjectFileScrubbers.java.

The logic is pretty simple, do we have a pattern in nixpkgs for hooks that postprocess files to make them deterministic?
