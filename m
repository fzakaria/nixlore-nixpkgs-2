From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: What is the status & plan for lispPackages vs .._new?
Date: Tue, 18 Oct 2022 06:39:42 +0000
Message-ID: <196545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196545
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As @rapenne-s remarks in an unrelated PR:

> I see some packages build failures with `nixpkgs-review` and I'm not aware of the state of lispPackages_new, but given the name I suppose it's a work in progress?

_Originally posted by @rapenne-s in https://github.com/NixOS/nixpkgs/issues/195378#issuecomment-1273733682_

I'd love to know what exactly the plan is with lispPackages vs lispPackages-new. Which one is the future? Are we supposed to figure it out as users? Is this a competition? Or is there a consensus that _new will definitely overtake the regular one? Or is it perhaps abandoned? (it was recently updated so I guess not)

I'm currently using _new because of the name, really :/ I don't have the nix chops to evaluate it by any other metric.

There are some TODOs in the _new readme which I'm loath to investigate if the entire thing is moribund.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196545
