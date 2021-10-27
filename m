From: "cherryblossom000" <cherryblossom000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update mongodb to 4.4/5.0
Date: Wed, 27 Oct 2021 10:02:02 +0000
Message-ID: <137939.c952752241@nixpkgs.nixlore.dev>
In-Reply-To: <137939@nixpkgs.nixlore.dev>
References: <137939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137939#issuecomment-952752241
X-GitHub-Login: cherryblossom000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MongoDB 5.0.3 is the latest version, and 

> MongoDB version 5.0.2 is not recommended for production use due to critical issues [WT-7984](https://jira.mongodb.org/browse/WT-7984) and [WT-7995](https://jira.mongodb.org/browse/WT-7995), fixed in later versions. Use the latest available patch release version.

https://docs.mongodb.com/upcoming/release-notes/5.0/

These issues were fixed in 4.4.9 and 5.0.3. Also, the latest version of MongoDB v4 is also 4.4.10.
