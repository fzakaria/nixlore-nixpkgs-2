From: "babariviere" <babariviere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform: set ldflags
Date: Thu, 09 Dec 2021 09:40:27 +0000
Message-ID: <149767.c989676641@nixpkgs.nixlore.dev>
In-Reply-To: <149767@nixpkgs.nixlore.dev>
References: <149767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149767#issuecomment-989676641
X-GitHub-Login: babariviere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the doc itself:

```
-s
	Omit the symbol table and debug information.
	
-w
	Omit the DWARF symbol table.
```

So I guess it's ok
