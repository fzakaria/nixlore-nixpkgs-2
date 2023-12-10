From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muzika: unstable-2023-06-07 -> unstable-2023-11-07
Date: Sun, 10 Dec 2023 17:08:58 +0000
Message-ID: <237537.c1849023209@nixpkgs.nixlore.dev>
In-Reply-To: <237537@nixpkgs.nixlore.dev>
References: <237537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237537#issuecomment-1849023209
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also when trying to play music I am always hitting the following error and so far the internet could not help me with that.

```
(com.vixalien.muzika:164332): Gjs-Console-CRITICAL **: 18:08:23.095: error during playback Error from element /GstPlayBin3:playbin3/GstURIDecodeBin3:uridecodebin3/GstURISourceBin:urisourcebin0: Your GStreamer installation is missing a plug-in.
Your GStreamer installation is missing a plug-in.
../gst/playback/gsturisourcebin.c(761): new_demuxer_pad_added_cb (): /GstPlayBin3:playbin3/GstURIDecodeBin3:uridecodebin3/GstURISourceBin:urisourcebin0:
Adaptive demuxer is not streams-aware, check your installation
```
