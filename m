From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] parsedmarc: Add package and NixOS module
Date: Thu, 03 Jun 2021 16:34:49 +0000
Message-ID: <125404.c854011092@nixpkgs.nixlore.dev>
In-Reply-To: <125404@nixpkgs.nixlore.dev>
References: <125404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125404#issuecomment-854011092
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fadenb Yep, I haven't had any issues deploying the dashboard. It lists a newer elastic version than the one in use, but grafana doesn't seem to care (and it's not using any features that would require a newer version, afaict).
