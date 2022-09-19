From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.lektor fails to build: Could not find a version that satisfies the requirement mistune<2,>=0.7.0
Date: Mon, 19 Sep 2022 16:58:18 +0000
Message-ID: <191943.c1251292728@nixpkgs.nixlore.dev>
In-Reply-To: <191943@nixpkgs.nixlore.dev>
References: <191943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191943#issuecomment-1251292728
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like mistune 2.x compatibility was added in 9b8613da5e9b67924a3289553a709199f3d344b4 which included in Lektor v3.3.6.
