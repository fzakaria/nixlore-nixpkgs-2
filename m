From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_*: don't force gcc8 on aarch64-linux
Date: Wed, 06 Apr 2022 11:53:31 +0000
Message-ID: <167517.c1090180837@nixpkgs.nixlore.dev>
In-Reply-To: <167517@nixpkgs.nixlore.dev>
References: <167517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167517#issuecomment-1090180837
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this last year, seems it was still needed.

@ofborg build go_1_16 go_1_17 go_1_18 go_2-dev
