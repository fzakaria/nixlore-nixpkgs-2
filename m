From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s3ql: 3.3.2 -> 3.7.2
Date: Sun, 16 May 2021 21:13:48 +0000
Message-ID: <123183.c841878563@nixpkgs.nixlore.dev>
In-Reply-To: <123183@nixpkgs.nixlore.dev>
References: <123183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123183#issuecomment-841878563
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/tmp` is typically a tmpfs. However, grahamc may have configured it differently for builders
