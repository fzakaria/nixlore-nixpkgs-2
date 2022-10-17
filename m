From: "gbpdt" <gbpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apache-airflow: 2.3.4 -> 2.4.1
Date: Mon, 17 Oct 2022 16:50:39 +0000
Message-ID: <194113.c1281164416@nixpkgs.nixlore.dev>
In-Reply-To: <194113@nixpkgs.nixlore.dev>
References: <194113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194113#issuecomment-1281164416
X-GitHub-Login: gbpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure how useful a check of just the web ui is without any of the other machinery working around it.

You can invoke the built-in bash and python operator examples and check they run, which seems like a worthwhile end-to-end test.
