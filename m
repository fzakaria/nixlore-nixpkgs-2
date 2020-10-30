From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.NetAsyncWebSocket: init at 0.13
Date: Fri, 30 Oct 2020 02:13:30 +0000
Message-ID: <102071.c719127720@nixpkgs.nixlore.dev>
In-Reply-To: <102071@nixpkgs.nixlore.dev>
References: <102071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102071#issuecomment-719127720
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (Can also disable network testing completely, esp. on sandbox)

I think this failure is because of the sandbox. I would be fine with disabling tests von darwin which is better than a broken package.
