From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prosody: add cloud_notify_encrypted module
Date: Sun, 29 Jan 2023 17:18:20 +0000
Message-ID: <213320.c1407720797@nixpkgs.nixlore.dev>
In-Reply-To: <213320@nixpkgs.nixlore.dev>
References: <213320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213320#issuecomment-1407720797
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> only did doc updates and never used prosody, so all we can do is comment on the docs. also not he. slightly_smiling_face

woops x2 -- sorry, and thanks for the review!

> probably better to let users choose whether they want to enable these or not. any extension would potentially increase attack surface, right?

I've toggled the default to off for now as that's what I also had in mind; it's probably useless for anyone not having Siskin users.
