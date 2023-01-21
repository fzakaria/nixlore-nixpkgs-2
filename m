From: "jdbaldry" <jdbaldry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Sat, 21 Jan 2023 17:50:14 +0000
Message-ID: <201562.c1399298504@nixpkgs.nixlore.dev>
In-Reply-To: <201562@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#issuecomment-1399298504
X-GitHub-Login: jdbaldry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to make the changes to use Nixpkgs libraries but I think importing system libraries isn't supported by the project (https://github.com/osquery/osquery/issues/6286) and I'm not experienced enough with CMake projects to make the necessary changes in a timely fashion. Is using the Nixpkgs libraries a blocker to merging this package?
