From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloneit: init at 0.1.0
Date: Fri, 04 Nov 2022 11:43:54 +0000
Message-ID: <199374.c1303306993@nixpkgs.nixlore.dev>
In-Reply-To: <199374@nixpkgs.nixlore.dev>
References: <199374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199374#issuecomment-1303306993
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin build fails, you can check #193129 for how to fix it (or restrict the platform if the package won't work on darwin).
