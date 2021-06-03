From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitRepo: Add import to ssl module to avoid runtime error
Date: Thu, 03 Jun 2021 04:02:44 +0000
Message-ID: <125373.c853544133@nixpkgs.nixlore.dev>
In-Reply-To: <125373@nixpkgs.nixlore.dev>
References: <125373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125373#issuecomment-853544133
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wizeman I added your commit here but it seems like it is fixing the issue at wrong place no? Shouldn't it to be included on the gitRepo wrapper?
