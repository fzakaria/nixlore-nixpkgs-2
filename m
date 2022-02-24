From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] survex: 1.2.44 -> 1.4.1
Date: Thu, 24 Feb 2022 18:19:51 +0000
Message-ID: <160899.r892820194@nixpkgs.nixlore.dev>
In-Reply-To: <160899@nixpkgs.nixlore.dev>
References: <160899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160899#pullrequestreview-892820194
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@c0bw3b Turns out @goatchurchprime performed runtime testing of the result and that it works fine, but he did not communicate this on Github. Please ignore my request to revert. I see that Python3 is just a nativeBuildInput, so this should be fine.
