From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add github action to wait for ofborg
Date: Tue, 21 Jul 2020 08:37:07 +0000
Message-ID: <93581.c661718661@nixpkgs.nixlore.dev>
In-Reply-To: <93581@nixpkgs.nixlore.dev>
References: <93581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93581#issuecomment-661718661
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Where do you have the information from that we have limits? This looks like there are only for private repos: 

Ah, must have misremembered. Concurrent jobs and API requests may be an issue?

https://docs.github.com/en/actions/getting-started-with-github-actions/about-github-actions#usage-limits
