From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] abseil-cpp: unpin used version
Date: Sun, 18 Jun 2023 21:21:23 +0000
Message-ID: <236328.c1596273072@nixpkgs.nixlore.dev>
In-Reply-To: <236328@nixpkgs.nixlore.dev>
References: <236328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236328#issuecomment-1596273072
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes generally look good to me.
Redpanda is unfortunately broken at the moment and need an update (which is pending). So removing the need for pinning for redpanda should be fine.
Let me know if you are looking for more feedback or a merge .
