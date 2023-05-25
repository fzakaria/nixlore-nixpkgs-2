From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchCrate: allow overriding `registryDl`
Date: Thu, 25 May 2023 20:56:58 +0000
Message-ID: <234066.c1563497175@nixpkgs.nixlore.dev>
In-Reply-To: <234066@nixpkgs.nixlore.dev>
References: <234066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234066#issuecomment-1563497175
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

last time I tried that will cause a mass rebuild due to the change in derivation name, so I wanted to make this PR easier to review and put the mass rebuild in a separate PR
