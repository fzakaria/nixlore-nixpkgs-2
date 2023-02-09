From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.opcache: remove flaky test on darwin
Date: Thu, 09 Feb 2023 22:21:31 +0000
Message-ID: <215539.c1424914986@nixpkgs.nixlore.dev>
In-Reply-To: <215539@nixpkgs.nixlore.dev>
References: <215539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215539#issuecomment-1424914986
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you get the full logs of the test failures (build with `-K` flag and look at the log files in the tests directory in the build directory)?
