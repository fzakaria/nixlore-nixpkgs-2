From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.mautrix: 0.19.11 -> 0.19.12
Date: Sun, 23 Apr 2023 11:19:37 +0000
Message-ID: <227545.c1519039853@nixpkgs.nixlore.dev>
In-Reply-To: <227545@nixpkgs.nixlore.dev>
References: <227545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227545#issuecomment-1519039853
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I double checked and I indeed misplaced the problem here. 8a9ab3b fixes the issue without any config change. The problem was the original update.
