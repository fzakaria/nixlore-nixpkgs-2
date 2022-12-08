From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: escript is not in $PATH
Date: Thu, 08 Dec 2022 13:37:49 +0000
Message-ID: <204781.c1342750933@nixpkgs.nixlore.dev>
In-Reply-To: <204781@nixpkgs.nixlore.dev>
References: <204781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204781#issuecomment-1342750933
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure `escript` is not in path? Erlang broke for me after this change. Opened a PR to fix it. I'm trying to understand the issue you are facing. (without this patch)

![image](https://user-images.githubusercontent.com/5861043/206460337-d5af5500-1703-445c-b075-e4fec64ee37e.png)
