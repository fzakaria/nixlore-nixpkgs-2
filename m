From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nicotine-plus: 3.2.4 -> 3.2.6
Date: Sat, 22 Oct 2022 17:07:28 +0000
Message-ID: <190262.c1287857240@nixpkgs.nixlore.dev>
In-Reply-To: <190262@nixpkgs.nixlore.dev>
References: <190262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190262#issuecomment-1287857240
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I can tell some stupid initialization error is coming up out of GTK and Nicotine catches it and prints the string "Cannot find GTK 3, please install it". What is happening here is something is breaking and the Python developer is blaming the user and taking no responsibility.
