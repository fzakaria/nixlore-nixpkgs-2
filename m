From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.05] step-ca: 0.15.15 -> 0.16.0
Date: Thu, 29 Jul 2021 20:11:47 +0000
Message-ID: <131958.c889426497@nixpkgs.nixlore.dev>
In-Reply-To: <131958@nixpkgs.nixlore.dev>
References: <131958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131958#issuecomment-889426497
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As you are against merging I would wait a week or so for a reply of upstream. Depending on the response I will continue the discussion. I understand that the average package is not being bumped even if the version is not officially supported. A certificate authority is in my opinion uneasy ground. Either we mess it up because we don't update or we mess it up because we update. Also smallstep is not super popular that I would believe they request a CVE for every security fix. But let's just wait for upstream for now.
