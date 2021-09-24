From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sigtool: 4a3719b4 -> 2a13539d
Date: Fri, 24 Sep 2021 02:37:24 +0000
Message-ID: <138453.c926298211@nixpkgs.nixlore.dev>
In-Reply-To: <138453@nixpkgs.nixlore.dev>
References: <138453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138453#issuecomment-926298211
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aw, I didn't want to make you drop c++17 features. Filesystem works fine on clang 7, you just have to link the separate libc++fs. But we can do it whichever way you prefer.
