From: "00-matt" <00-matt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wownero: 0.8.0.1 -> 0.9.2.2
Date: Sun, 11 Apr 2021 09:18:36 +0000
Message-ID: <117868.c817276331@nixpkgs.nixlore.dev>
In-Reply-To: <117868@nixpkgs.nixlore.dev>
References: <117868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117868#issuecomment-817276331
X-GitHub-Login: 00-matt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this package can't be updated it should be dropped.

Old versions contain a DoS vulnerability and also cannot connect to the new network, which will be very confusing to users.
