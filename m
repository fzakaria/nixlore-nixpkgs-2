From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix rust nondeterminism
Date: Sat, 30 Apr 2022 15:01:24 +0000
Message-ID: <170981.c1114002687@nixpkgs.nixlore.dev>
In-Reply-To: <170981@nixpkgs.nixlore.dev>
References: <170981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170981#issuecomment-1114002687
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1 has slightly better performance at what is usually a tiny build speed cost. I think 1 is fine for now as it seemed the most popular. We can always hear arguments to change the value later.
