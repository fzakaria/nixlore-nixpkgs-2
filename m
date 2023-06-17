From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjxl: 0.8.1 -> 0.8.2
Date: Sat, 17 Jun 2023 14:27:52 +0000
Message-ID: <237913.c1595774629@nixpkgs.nixlore.dev>
In-Reply-To: <237913@nixpkgs.nixlore.dev>
References: <237913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237913#issuecomment-1595774629
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream changelog looks good. The security fix is the only commit between the 2 versions, API and ABI are unchanged, so there should be no dependent package breakages given that the package itself builds.

Merging.
