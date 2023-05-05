From: "sagikazarmark" <sagikazarmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: 1.2.475 -> 1.3.450
Date: Fri, 05 May 2023 13:39:15 +0000
Message-ID: <228984.c1536278120@nixpkgs.nixlore.dev>
In-Reply-To: <228984@nixpkgs.nixlore.dev>
References: <228984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228984#issuecomment-1536278120
X-GitHub-Login: sagikazarmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MrTarantoga I can do that. I have access to both x86 and M1 MacBooks.

I built quarto from this PR. While the build succeeds, for self check I get the same error.

Also, when trying to build my project (https://github.com/sagikazarmark/slides.sagikazarmark.hu) with Quarto, I get the following error:

```
Could not find data file templates/styles.citations.html
```
