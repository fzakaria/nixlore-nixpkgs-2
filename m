From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrootd: init at 5.4.0
Date: Tue, 15 Feb 2022 09:09:32 +0000
Message-ID: <160102.c1040029273@nixpkgs.nixlore.dev>
In-Reply-To: <160102@nixpkgs.nixlore.dev>
References: <160102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160102#issuecomment-1040029273
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to make it build on Darwin by replacing libkrb5 with libheimdal and adjust the injection of platform-specific dependency e.g. systemd.
