From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] github-runner: 2.284.0 -> 2.285.1
Date: Thu, 02 Dec 2021 22:11:33 +0000
Message-ID: <148342.c985042871@nixpkgs.nixlore.dev>
In-Reply-To: <148342@nixpkgs.nixlore.dev>
References: <148342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148342#issuecomment-985042871
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Didn't test an action yet which actually requires Node.js 16:

https://github.com/actions/runner/blob/a519f96a410a10c4be6e38e8249d33a9b25f716b/src/Test/TestData/node16action.yml#L18-L19
