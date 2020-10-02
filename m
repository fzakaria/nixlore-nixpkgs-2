From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: device files for Brother DS-620 scanner owned by group "disk" despite udev rules
Date: Fri, 02 Oct 2020 12:50:06 +0000
Message-ID: <99221.c702715606@nixpkgs.nixlore.dev>
In-Reply-To: <99221@nixpkgs.nixlore.dev>
References: <99221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99221#issuecomment-702715606
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like #86730 is the same root cause, and has further debugging.

#90201 seems to be a duplicate of this issue.
