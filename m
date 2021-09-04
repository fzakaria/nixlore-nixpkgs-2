From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] step-ca: re-enable tests on darwin by enabling local networking
Date: Sat, 04 Sep 2021 21:47:08 +0000
Message-ID: <136722.r746597262@nixpkgs.nixlore.dev>
In-Reply-To: <136722@nixpkgs.nixlore.dev>
References: <136722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136722#pullrequestreview-746597262
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't `doCheck` need to be set to true as it's false by default?
