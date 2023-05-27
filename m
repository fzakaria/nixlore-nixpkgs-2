From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] victoriametrics: 1.89.1 -> 1.91.0
Date: Sat, 27 May 2023 17:50:37 +0000
Message-ID: <228961.c1565616058@nixpkgs.nixlore.dev>
In-Reply-To: <228961@nixpkgs.nixlore.dev>
References: <228961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228961#issuecomment-1565616058
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the other test is failing possibly because we didn't include a patch for https://github.com/VictoriaMetrics/VictoriaMetrics/commit/4060f3f261cb41d97df719e6c60b71be19829301? We might as well wait for the next release because they come pretty frequently.
