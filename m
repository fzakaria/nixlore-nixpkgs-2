From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] normcap: init at 0.4.4
Date: Thu, 26 Oct 2023 05:14:31 +0000
Message-ID: <253578.c1780427968@nixpkgs.nixlore.dev>
In-Reply-To: <253578@nixpkgs.nixlore.dev>
References: <253578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253578#issuecomment-1780427968
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> $ normcap
> 16:53:05 - ERROR   - normcap:211 - [QT] qtfatalmsg - this application failed to start because no qt platform plugin could be initialized. reinstalling the application may fix this problem.
> 
> available platform plugins are: eglfs, linuxfb, minimal, minimalegl, offscreen, vkkhrdisplay, vnc, xcb.
> 
> fish: Job 1, 'normcap' terminated by signal SIGABRT (Abort)
> ```
> 
> Am I doing something wrong? Or is this a regression?

Might wanna create a issue, I can't reproduce this.
