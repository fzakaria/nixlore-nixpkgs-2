From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] plasma5: 5.21.5 -> 5.22
Date: Tue, 22 Jun 2021 19:45:42 +0000
Message-ID: <127389.c866282640@nixpkgs.nixlore.dev>
In-Reply-To: <127389@nixpkgs.nixlore.dev>
References: <127389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127389#issuecomment-866282640
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I know, but since `ksysguard` was removed from `buildInputs`, `system-monitor` app and resources monitoring widgets stopped working, maybe some lib which was provided or pulled by `ksysguard` package either at build or runtime made these functionality stop working
