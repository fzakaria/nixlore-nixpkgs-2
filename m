From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soil: fix dead url, enable on darwin
Date: Tue, 27 Oct 2020 20:07:01 +0000
Message-ID: <101042.c717508157@nixpkgs.nixlore.dev>
In-Reply-To: <101042@nixpkgs.nixlore.dev>
References: <101042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101042#issuecomment-717508157
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm yeah that's fair, I just thought the cmake cleanup was convenient because it would do most of the cross-platform compat work for us. Would it be preferable to grab it from another repo's archive? I see a handful in https://repology.org/project/soil/versions.
