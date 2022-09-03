From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.cagebreak: fix by enabling udisks2
Date: Sat, 03 Sep 2022 12:15:30 +0000
Message-ID: <189415.c1236107947@nixpkgs.nixlore.dev>
In-Reply-To: <189415@nixpkgs.nixlore.dev>
References: <189415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189415#issuecomment-1236107947
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the test fix :) However, only polkit is required for cagebreak. I've opened a followup PR for that: https://github.com/NixOS/nixpkgs/pull/189589
