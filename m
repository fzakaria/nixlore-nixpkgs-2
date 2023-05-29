From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] secretive: init at 2.3.0
Date: Mon, 29 May 2023 20:00:58 +0000
Message-ID: <231030.c1567471006@nixpkgs.nixlore.dev>
In-Reply-To: <231030@nixpkgs.nixlore.dev>
References: <231030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231030#issuecomment-1567471006
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure about adding the app itself anymore, but the tester can still be useful to catch problems on Apple Silicon Macs which require signing (even ad-hoc signing suffices). I'll probably change the scope of the PR.
