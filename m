From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] patchShebangs: performance/readability optimization
Date: Wed, 05 Aug 2020 06:03:50 +0000
Message-ID: <94642.c668998650@nixpkgs.nixlore.dev>
In-Reply-To: <94642@nixpkgs.nixlore.dev>
References: <94642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94642#issuecomment-668998650
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We might want to find a way of clearing unneeded jobs.
> 
> ![Screen Shot 2020-08-05 at 09 01 19](https://user-images.githubusercontent.com/59103226/89353689-48d04c00-d6fa-11ea-8d0f-c4d8d2187819.png)

Travis has a feature to cancel previous jobs. For github there was a github action that emulates this behavior.
