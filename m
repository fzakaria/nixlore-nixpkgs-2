From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crystal: refactor and add 0.35.1
Date: Tue, 17 Nov 2020 01:10:21 +0000
Message-ID: <103987.c728593886@nixpkgs.nixlore.dev>
In-Reply-To: <103987@nixpkgs.nixlore.dev>
References: <103987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103987#issuecomment-728593886
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GrandPlan(tm) was to keep the latest version of crystal that made it into a supported NixOS version around in unstable. That's 0.32 for 20.03 and 0.34 for 20.09. 20.03 will soon no longer be actively maintained and we can drop < 0.34
