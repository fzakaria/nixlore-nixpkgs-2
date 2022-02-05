From: "yshym" <yshym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abseil-cpp: provide multiple versions
Date: Sat, 05 Feb 2022 23:05:46 +0000
Message-ID: <158248.c1030711894@nixpkgs.nixlore.dev>
In-Reply-To: <158248@nixpkgs.nixlore.dev>
References: <158248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158248#issuecomment-1030711894
X-GitHub-Login: yshym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built every package which is directly dependent on either of versions on `x86_64-linux`. Target branch is `staging` because the changes will lead to 250+ rebuilds
