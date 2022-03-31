From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsoncpp: enable static and USING_SECURE_MEMORY
Date: Thu, 31 Mar 2022 08:03:35 +0000
Message-ID: <166415.c1084235219@nixpkgs.nixlore.dev>
In-Reply-To: <166415@nixpkgs.nixlore.dev>
References: <166415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166415#issuecomment-1084235219
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 

I'm not an expert in pkg-config, but I believe we are already doing this for glibc, although we may have to craft a pkg-config file for the static output.
