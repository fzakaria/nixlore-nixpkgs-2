From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpactor: init at 2023.01.21
Date: Fri, 07 Apr 2023 16:35:13 +0000
Message-ID: <225054.r1376376382@nixpkgs.nixlore.dev>
In-Reply-To: <225054@nixpkgs.nixlore.dev>
References: <225054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225054#pullrequestreview-1376376382
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I would not use `let/in` in this particular case... Or then I make sur to avoid duplicated attributes like `src`.
