From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/akkoma: Unable to enable both akkoma and pleroma
Date: Tue, 27 Dec 2022 22:07:00 +0000
Message-ID: <208027.c1366204053@nixpkgs.nixlore.dev>
In-Reply-To: <208027@nixpkgs.nixlore.dev>
References: <208027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208027#issuecomment-1366204053
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We set `RELEASE_NAME` in the environment to avoid this issue, but this appears to be insufficient judging by your observation.
