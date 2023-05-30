From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gitlab: 15.11.6 -> 16.0.1
Date: Tue, 30 May 2023 12:00:54 +0000
Message-ID: <233904.c1568310661@nixpkgs.nixlore.dev>
In-Reply-To: <233904@nixpkgs.nixlore.dev>
References: <233904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233904#issuecomment-1568310661
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would prefer if the docker registry module would not be duplicated, as long as they are similar. Both maintenance-wise and evaluation performance wise.
