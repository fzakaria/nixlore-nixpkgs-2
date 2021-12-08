From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix the syntax error on tt-rss config file
Date: Wed, 08 Dec 2021 16:54:52 +0000
Message-ID: <148696.c988991673@nixpkgs.nixlore.dev>
In-Reply-To: <148696@nixpkgs.nixlore.dev>
References: <148696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148696#issuecomment-988991673
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think so as my current config file contains:
```
 putenv('TTRSS_DB_PASS=');
```
