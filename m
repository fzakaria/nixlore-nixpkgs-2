From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rstudio 2023 09 0 463
Date: Fri, 15 Sep 2023 20:18:31 +0000
Message-ID: <252047.c1721814799@nixpkgs.nixlore.dev>
In-Reply-To: <252047@nixpkgs.nixlore.dev>
References: <252047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252047#issuecomment-1721814799
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We need to confirm that quarto knitting and visual mode work in this build - both server and application modes. Neither worked for me when I tried this branch. I'll give it another try soon. Thanks, @Kupac for taking this further.

Interesting. Knitting worked for me, but will try again. Visual mode never worked, and we agreed on Matrix that rstudio is already useful without it, so we should release without. Unless you have some ideas how to debug. I only see a spinning loading wheel.
