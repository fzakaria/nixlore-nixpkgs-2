From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-autosuggestions: ZSH_AUTOSUGGEST_STRATEGY array
Date: Tue, 08 Mar 2022 09:58:50 +0000
Message-ID: <161701.c1061601255@nixpkgs.nixlore.dev>
In-Reply-To: <161701@nixpkgs.nixlore.dev>
References: <161701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161701#issuecomment-1061601255
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the line is now 
`export ZSH_AUTOSUGGEST_STRATEGY=(history match_prev_cmd)`
so its correct now https://github.com/zsh-users/zsh-autosuggestions#suggestion-strategy
