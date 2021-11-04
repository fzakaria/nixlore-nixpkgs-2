From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glog: 0.4.0 -> 0.5.0, also enable tests
Date: Thu, 04 Nov 2021 02:23:59 +0000
Message-ID: <144561.c960381786@nixpkgs.nixlore.dev>
In-Reply-To: <144561@nixpkgs.nixlore.dev>
References: <144561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144561#issuecomment-960381786
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the same issue as https://github.com/google/glog/issues/709 on x86_64-darwin, and it happens on master as well. Maybe best to exclude that test for now
