From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxwidgets: fix building 3.1 on darwin
Date: Thu, 17 Mar 2022 12:43:43 +0000
Message-ID: <163335.c1070882294@nixpkgs.nixlore.dev>
In-Reply-To: <163335@nixpkgs.nixlore.dev>
References: <163335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163335#issuecomment-1070882294
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tfmoraes I updated the PR to make 3.1 build on darwin. Please take a look. I'm wondering should we carve out a dedicated version without gtk, just for mac?
