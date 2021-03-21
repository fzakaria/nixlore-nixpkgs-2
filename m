From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] inspircd: init at 3.9.0
Date: Sun, 21 Mar 2021 10:57:47 +0000
Message-ID: <117073.c803554453@nixpkgs.nixlore.dev>
In-Reply-To: <117073@nixpkgs.nixlore.dev>
References: <117073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117073#issuecomment-803554453
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The resulting build has a `lib/` with the API as .sos, we should split that into a different output.
