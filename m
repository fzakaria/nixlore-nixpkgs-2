From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] swaytools: init at 0.1.0
Date: Sat, 19 Feb 2022 16:43:57 +0000
Message-ID: <160892.c1046057427@nixpkgs.nixlore.dev>
In-Reply-To: <160892@nixpkgs.nixlore.dev>
References: <160892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160892#issuecomment-1046057427
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AtilaSaraiva usually ofborg takes 5 minutes plus however long the package builds (sometimes there's a queue, you see a "waiting for ofborg" task then). You can see the hooks under an unmerged pullrequest (and if they're all green/grey then they're done).

![image](https://user-images.githubusercontent.com/7735145/154810153-d704f78a-830e-416c-9c11-ac3ec322e1e4.png)
