From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sbcl: 2.2.9 -> 2.2.10
Date: Tue, 15 Nov 2022 09:37:36 +0000
Message-ID: <200994.c1315042841@nixpkgs.nixlore.dev>
In-Reply-To: <200994@nixpkgs.nixlore.dev>
References: <200994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200994#issuecomment-1315042841
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of old versions, I remember leaving some in when things got broken, but if lispPackages build on Linux and mostly build on Darwin, I think we might clean out even all but the previous one (just out of caution as there are actually non-trivial changes requiring reaction so who knows).
