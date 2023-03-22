From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGo{Module,Package}: fix precedence for or operator
Date: Wed, 22 Mar 2023 07:49:43 +0000
Message-ID: <194222.c1479053895@nixpkgs.nixlore.dev>
In-Reply-To: <194222@nixpkgs.nixlore.dev>
References: <194222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194222#issuecomment-1479053895
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qbit, @zowoq, gentle ping, can you take a look at this please?

I understand that fixing this may not be a high priority since the bug doesn’t affect packages in Nixpkgs, but the PR was created *almost 6 months ago*… :smiling_face_with_tear:
