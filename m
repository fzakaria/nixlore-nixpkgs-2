From: "ralismark" <ralismark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.dendrite: change ExecStartPre to a list
Date: Thu, 02 Mar 2023 13:16:58 +0000
Message-ID: <178447.c1451852787@nixpkgs.nixlore.dev>
In-Reply-To: <178447@nixpkgs.nixlore.dev>
References: <178447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178447#issuecomment-1451852787
X-GitHub-Login: ralismark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm this change allows adding more `ExecStartPre` entries.
