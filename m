From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dontmerge: tracker: enable test on darwin
Date: Tue, 02 May 2023 09:58:50 +0000
Message-ID: <229437.c1531200449@nixpkgs.nixlore.dev>
In-Reply-To: <229437@nixpkgs.nixlore.dev>
References: <229437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229437#issuecomment-1531200449
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm not very sure what to try next, closing for now :thinking: 

e.g. in https://github.com/NixOS/nixpkgs/pull/228107 the libadwaita test also runs fine in github-actions runner, I am actually quite curious what are the difference between ofborg builder and that (sandbox? environment variables?)

Well at least the datetime formate issue is fixed, likely
