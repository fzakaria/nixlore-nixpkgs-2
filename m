From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emscripten: 3.1.39 -> 3.1.40
Date: Thu, 01 Jun 2023 16:12:22 +0000
Message-ID: <235216.c1572344407@nixpkgs.nixlore.dev>
In-Reply-To: <235216@nixpkgs.nixlore.dev>
References: <235216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235216#issuecomment-1572344407
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LLVM backport request was approved. This should make it into 16.0.5. I'll leave this as draft until a new LLVM point release is cut, which can be a followup to #235219. After that, I can remove the backports from this PR and have it cleanly just update emscripten.
