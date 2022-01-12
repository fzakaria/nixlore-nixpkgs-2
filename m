From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buho: init at 2.1.1
Date: Wed, 12 Jan 2022 13:44:45 +0000
Message-ID: <153838.c1011060582@nixpkgs.nixlore.dev>
In-Reply-To: <153838@nixpkgs.nixlore.dev>
References: <153838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153838#issuecomment-1011060582
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually the missing icons imply that the app expects the icons in a certain place, however that place does not exist. Sometimes it can be solved by wrapping the app, setting some environment variable in order to tell the app where are the icons.
