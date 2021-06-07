From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abseil-cpp: remove setting of CMAKE_CXX_STANDARD flag
Date: Mon, 07 Jun 2021 18:08:37 +0000
Message-ID: <126105.c856151235@nixpkgs.nixlore.dev>
In-Reply-To: <126105@nixpkgs.nixlore.dev>
References: <126105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126105#issuecomment-856151235
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like I did that while bumping `cbc` and `or-tools` in #112951. Let's make sure to test those libraries with this change.
