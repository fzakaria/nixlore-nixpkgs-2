From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix GHC loadArchive clang++ error on macOS
Date: Sat, 18 Mar 2023 17:39:03 +0000
Message-ID: <149942.c1474925883@nixpkgs.nixlore.dev>
In-Reply-To: <149942@nixpkgs.nixlore.dev>
References: <149942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149942#issuecomment-1474925883
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maksar This is equivalent to the patch proposed in this PR and as mentioned above, GHC upstream thinks that the patch breaks legitimate use cases.
