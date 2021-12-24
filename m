From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blender: 2.93.5 -> 3.0.0, keep old as blender_2_93, refactor, support wayland
Date: Fri, 24 Dec 2021 00:50:33 +0000
Message-ID: <148550.c1000586436@nixpkgs.nixlore.dev>
In-Reply-To: <148550@nixpkgs.nixlore.dev>
References: <148550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148550#issuecomment-1000586436
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, wrapper seems to work, i'm not sure at all how to be with darwin, i can't (not too bothered to) test cuda support there, was it even working before? :moyai:

Also notice that opensubdiv is built without cuda support now, i'm not really sure what are the outcomes.

Also, ofborg figured out that this merge request has a clean-up? damn boy is smart
