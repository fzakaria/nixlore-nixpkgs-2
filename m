From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin-native: init at 1.5.31
Date: Fri, 08 Oct 2021 02:53:44 +0000
Message-ID: <138343.c938297505@nixpkgs.nixlore.dev>
In-Reply-To: <138343@nixpkgs.nixlore.dev>
References: <138343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138343#issuecomment-938297505
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another argument for the separation of them in the two files is: kotlin-native is precompiled whereas kotlin is not.

Both are precompiled though. (Admittedly it would be better to build rather than fetching the built artifacts)
