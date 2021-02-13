From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: 9.5.24 -> 9.5.25, 9.6.20 -> 9.6.21, 10.15 -> 10.16, 11.10 -> 11.11, 12.5 -> 12.6, 13.1 -> 13.2
Date: Sat, 13 Feb 2021 03:18:55 +0000
Message-ID: <112853.c778553979@nixpkgs.nixlore.dev>
In-Reply-To: <112853@nixpkgs.nixlore.dev>
References: <112853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112853#issuecomment-778553979
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build postgresql_9_5.tests
@ofborg build postgresql_9_6
@ofborg build postgresql_9_6.tests
@ofborg build postgresql_10
@ofborg build postgresql_10.tests
@ofborg build postgresql_11
@ofborg build postgresql_11.tests
@ofborg build postgresql_12
@ofborg build postgresql_12.tests
@ofborg build postgresql_13
@ofborg build postgresql_13.tests
