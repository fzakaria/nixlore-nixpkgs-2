From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] windmill: init at 1.60.0
Date: Mon, 16 Jan 2023 09:51:47 +0000
Message-ID: <186810.c1383773077@nixpkgs.nixlore.dev>
In-Reply-To: <186810@nixpkgs.nixlore.dev>
References: <186810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186810#issuecomment-1383773077
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the stability of librusty_v8 like across versions?
Are we going to have to maintain many versions/copies for each program?

--

also build is failing in ofborg. Looks like it's `pip-tools` causing the issue
