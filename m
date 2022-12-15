From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: detect duplicate modules
Date: Thu, 15 Dec 2022 12:05:13 +0000
Message-ID: <206061.c1352964037@nixpkgs.nixlore.dev>
In-Reply-To: <206061@nixpkgs.nixlore.dev>
References: <206061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206061#issuecomment-1352964037
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed it for uniformity with the other modules. There's no need to include `nginx` or `module` in the name of something that's exposed under `nginxModules`.
