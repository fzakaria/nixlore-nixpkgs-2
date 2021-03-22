From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbfd: Patch CVE-2020-35448
Date: Mon, 22 Mar 2021 15:48:55 +0000
Message-ID: <116757.c804175051@nixpkgs.nixlore.dev>
In-Reply-To: <116757@nixpkgs.nixlore.dev>
References: <116757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116757#issuecomment-804175051
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Pamplemousse it's just a race condition between the rebasing and retargetting, no matter what order you do it in. Don't worry about it :).
