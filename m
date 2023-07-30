From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feishin: init at 0.2.0
Date: Sun, 30 Jul 2023 15:40:43 +0000
Message-ID: <219005.c1657204129@nixpkgs.nixlore.dev>
In-Reply-To: <219005@nixpkgs.nixlore.dev>
References: <219005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219005#issuecomment-1657204129
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@onny this is the second PR that you merged with a broken eval (see https://github.com/NixOS/nixpkgs/pull/241299). This is particularly bad as it has an impact on all new contributions as their ofborg-eval will be failing.

I'm expecting committers to take ownership when creating issues for others. That means (1) acknowledging that this is an issue, (2) working actively to fix the issue.

Please give me a sign that you understand this, otherwise, I will be forced to remove your access. Feel free to reach out privately if you have questions.
