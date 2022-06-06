From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cassandra-cpp-driver: init at 2.16.2
Date: Mon, 06 Jun 2022 16:29:41 +0000
Message-ID: <176535.r996870902@nixpkgs.nixlore.dev>
In-Reply-To: <176535@nixpkgs.nixlore.dev>
References: <176535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176535#pullrequestreview-996870902
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me.

Two minor comments:
- other distributions call this package cassandra-cpp-driver https://repology.org/project/cassandra-cpp-driver/information would you mind renaming this one to match?
- according to the manual, this PR should have two commits
  * `maintainers: add npatsakula`
  * `cassandra_cpp: init at 2.16.2`

I'll leave this open for a few days anyway in case someone else has comments.

Reviewed-by: symphorien <symphorien@users.noreply.github.com>
