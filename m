From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asusctl: 4.5.2 -> 4.5.5
Date: Fri, 09 Dec 2022 10:16:44 +0000
Message-ID: <205257.c1344115919@nixpkgs.nixlore.dev>
In-Reply-To: <205257@nixpkgs.nixlore.dev>
References: <205257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205257#issuecomment-1344115919
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've fixed that earlier I think. Also, I don't think we need an option on the `asusd` service, should just `mkDefault` supergfxd to enabled.
