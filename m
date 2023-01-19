From: "ProducerMatt" <ProducerMatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsbkb: init at 1.1
Date: Thu, 19 Jan 2023 19:35:32 +0000
Message-ID: <211487.c1397501837@nixpkgs.nixlore.dev>
In-Reply-To: <211487@nixpkgs.nixlore.dev>
References: <211487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211487#issuecomment-1397501837
X-GitHub-Login: ProducerMatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by running `git rebase -i master` (instead of `HEAD~5`) and dropping the unrelated commit.
