From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Lamdera: 1.1.0 -> 1.2.0
Date: Mon, 04 Sep 2023 09:05:22 +0000
Message-ID: <252970.c1704890495@nixpkgs.nixlore.dev>
In-Reply-To: <252970@nixpkgs.nixlore.dev>
References: <252970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252970#issuecomment-1704890495
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand the backporting rules correctly, this shouldn't be necessary, as the former version should keep working, and upgrading might require steps (such as deleting caches, at least, this is what I had to do) that people on stable versions might not want to undertake.
