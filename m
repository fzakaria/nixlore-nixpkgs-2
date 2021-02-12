From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: enable brotli by default
Date: Fri, 12 Feb 2021 23:31:42 +0000
Message-ID: <112947.c778512386@nixpkgs.nixlore.dev>
In-Reply-To: <112947@nixpkgs.nixlore.dev>
References: <112947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112947#issuecomment-778512386
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
23:30 <gchristensen> I don't think it is a good idea to make it a goal to get rid of curlFull
23:30 <gchristensen> there is probably an 80/20 rule that applies to featureset and user need 
23:31 <gchristensen> and a 16M growth is fairly significant in the face of probably almost no users needing it 
```
