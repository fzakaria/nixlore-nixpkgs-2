From: "emummel20" <emummel20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Wed, 30 Jun 2021 00:56:27 +0000
Message-ID: <102547.c871018362@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-871018362
X-GitHub-Login: emummel20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently dealing with the same issue as OP is [here](https://www.reddit.com/r/Fedora/comments/ntisfr/recent_pipewire_update_broke_audio/). That post is regarding Fedora but I'm getting the exact same errors and so forth. Sound buttons not working. This is after adding boilerplate from the wiki

```
[root@nixos:~]# pipewire --version
pipewire
Compiled with libpipewire 0.3.30
Linked with libpipewire 0.3.30
```

According the OP from that post it was a bug introduced in a recent update? How do I modify the boilerplate to control the version I'm using please?
