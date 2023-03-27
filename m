From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-commander: 3.5.0 > 6.0.1
Date: Mon, 27 Mar 2023 11:35:58 +0000
Message-ID: <223371.r1358920585@nixpkgs.nixlore.dev>
In-Reply-To: <223371@nixpkgs.nixlore.dev>
References: <223371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223371#pullrequestreview-1358920585
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can drop urllib3 as it seems to be unused https://github.com/search?q=repo%3A8go%2Fmatrix-commander%20urllib3&type=code
