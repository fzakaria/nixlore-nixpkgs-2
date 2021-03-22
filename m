From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cypari2, cysignals: updates
Date: Mon, 22 Mar 2021 16:25:26 +0000
Message-ID: <117123.c804204887@nixpkgs.nixlore.dev>
In-Reply-To: <117123@nixpkgs.nixlore.dev>
References: <117123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117123#issuecomment-804204887
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the failure is unrelated I think the fix is out of scope for this PR. You could mark `sage` as broken on that platform for now to reduce the time hydra and others waste trying to build it and increase the "signal to noise ratio" of the CI.

Is this PR still a work in progress?
