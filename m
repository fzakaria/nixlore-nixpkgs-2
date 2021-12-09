From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] coq_8_15: init at 8.15+rc1
Date: Thu, 09 Dec 2021 10:13:57 +0000
Message-ID: <149673.c989708882@nixpkgs.nixlore.dev>
In-Reply-To: <149673@nixpkgs.nixlore.dev>
References: <149673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149673#issuecomment-989708882
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, this is a known issue which becomes irrelevant for macOS users because the source is downloaded directly from the official NixOS binary cache (which is why it has been there for many versions without being detected).
