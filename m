From: "adminy" <adminy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Fri, 05 Jul 2024 09:40:04 +0000
Message-ID: <225743.c2210550683@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2210550683
X-GitHub-Login: adminy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```log
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: [07-05 09:34:20.981] CamHAL[ERR] Failed to find NVM directory
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: [07-05 09:34:20.981] CamHAL[ERR] Failed to find NVM directory
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: [07-05 09:34:21.91] CamHAL[INF] aiqb file name HI556_1BG502T3_ADL.aiqb
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: [07-05 09:34:21.92] CamHAL[INF] aiqb file name HI556_1BG502T3_ADL.aiqb
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: [07-05 09:34:21.93] CamHAL[ERR] invalid media format, default value used.
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: [07-05 09:34:21.93] CamHAL[INF] aiqb file name HI556_CJFLE25_ADL.aiqb
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: [07-05 09:34:21.93] CamHAL[INF] aiqb file name HI556_CJFLE25_ADL.aiqb
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: [07-05 09:34:21.93] CamHAL[ERR] invalid media format, default value used.
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: [07-05 09:34:21.94] CamHAL[ERR] GetControl: Device node /dev/v4l-subdev16 IOCTL VIDIOC_G_EXT_CTRLS error: Invalid argument
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: [07-05 09:34:21.283] CamHAL[ERR] sensor output sub device is not set
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: Enter ia_aiq_get_aiqd_data()
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: Out-aiqd data size: 41480
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: [07-05 09:34:43.576] CamHAL[WAR] Failed to open file /run/camera/hi556-uf_VIDEO.aiqd, error No such file or directory
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: [07-05 09:34:50.631] CamHAL[ERR] Failed to find NVM directory
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: [07-05 09:34:50.631] CamHAL[ERR] Failed to find NVM directory
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: [07-05 09:34:50.718] CamHAL[INF] aiqb file name HI556_1BG502T3_ADL.aiqb
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: [07-05 09:34:50.718] CamHAL[INF] aiqb file name HI556_1BG502T3_ADL.aiqb
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: [07-05 09:34:50.719] CamHAL[ERR] invalid media format, default value used.
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: [07-05 09:34:50.719] CamHAL[INF] aiqb file name HI556_CJFLE25_ADL.aiqb
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: [07-05 09:34:50.719] CamHAL[INF] aiqb file name HI556_CJFLE25_ADL.aiqb
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: [07-05 09:34:50.719] CamHAL[ERR] invalid media format, default value used.
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: [07-05 09:34:50.719] CamHAL[ERR] GetControl: Device node /dev/v4l-subdev16 IOCTL VIDIOC_G_EXT_CTRLS error: Invalid argument
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: [07-05 09:34:50.873] CamHAL[ERR] sensor output sub device is not set
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: Enter ia_aiq_get_aiqd_data()
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: Out-aiqd data size: 41480
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: [07-05 09:34:51.750] CamHAL[WAR] Failed to open file /run/camera/hi556-uf_VIDEO.aiqd, error No such file or directory
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: [07-05 09:34:51.827] CamHAL[ERR] Failed to find NVM directory
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: [07-05 09:34:51.827] CamHAL[ERR] Failed to find NVM directory
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: [07-05 09:34:51.934] CamHAL[INF] aiqb file name HI556_1BG502T3_ADL.aiqb
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: [07-05 09:34:51.934] CamHAL[INF] aiqb file name HI556_1BG502T3_ADL.aiqb
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: [07-05 09:34:51.934] CamHAL[ERR] invalid media format, default value used.
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: [07-05 09:34:51.934] CamHAL[INF] aiqb file name HI556_CJFLE25_ADL.aiqb
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: [07-05 09:34:51.935] CamHAL[INF] aiqb file name HI556_CJFLE25_ADL.aiqb
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: [07-05 09:34:51.935] CamHAL[ERR] invalid media format, default value used.
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: [07-05 09:34:51.936] CamHAL[ERR] GetControl: Device node /dev/v4l-subdev16 IOCTL VIDIOC_G_EXT_CTRLS error: Invalid argument
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: [07-05 09:34:52.216] CamHAL[ERR] sensor output sub device is not set
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: Enter ia_aiq_get_aiqd_data()
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: Out-aiqd data size: 41480
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: [07-05 09:34:52.787] CamHAL[WAR] Failed to open file /run/camera/hi556-uf_VIDEO.aiqd, error No such file or directory
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: [07-05 09:34:52.856] CamHAL[ERR] Failed to find NVM directory
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: [07-05 09:34:52.857] CamHAL[ERR] Failed to find NVM directory
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: [07-05 09:34:52.940] CamHAL[INF] aiqb file name HI556_1BG502T3_ADL.aiqb
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: [07-05 09:34:52.940] CamHAL[INF] aiqb file name HI556_1BG502T3_ADL.aiqb
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: [07-05 09:34:52.940] CamHAL[ERR] invalid media format, default value used.
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: [07-05 09:34:52.940] CamHAL[INF] aiqb file name HI556_CJFLE25_ADL.aiqb
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: [07-05 09:34:52.940] CamHAL[INF] aiqb file name HI556_CJFLE25_ADL.aiqb
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: [07-05 09:34:52.940] CamHAL[ERR] invalid media format, default value used.
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: [07-05 09:34:52.941] CamHAL[ERR] GetControl: Device node /dev/v4l-subdev16 IOCTL VIDIOC_G_EXT_CTRLS error: Invalid argument
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: [07-05 09:34:53.173] CamHAL[ERR] sensor output sub device is not set
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: Enter ia_aiq_get_aiqd_data()
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: Out-aiqd data size: 41480
Jul 05 09:35:07 box v4l2-relayd-ipu6-start[46582]: [07-05 09:35:07.534] CamHAL[WAR] Failed to open file /run/camera/hi556-uf_VIDEO.aiqd, error No such file or directory
Jul 05 09:35:07 box systemd-timesyncd[1159]: Network configuration changed, trying to establish connection.
Jul 05 09:35:07 box v4l2-relayd-ipu6-post-stop[47000]: /dev/video28: Device or resource busy
Jul 05 09:35:07 box systemd[1]: v4l2-relayd-ipu6.service: Deactivated successfully.
Jul 05 09:35:07 box systemd[1]: v4l2-relayd-ipu6.service: Consumed 12.533s CPU time, no IP traffic.
Jul 05 09:35:07 box systemd-timesyncd[1159]: Contacted time server 131.111.8.61:123 (3.nixos.pool.ntp.org).
Jul 05 09:35:07 box systemd[1]: v4l2-relayd-ipu6.service: Scheduled restart job, restart counter is at 23.
Jul 05 09:35:07 box systemd[1]: Starting Streaming relay for v4l2loopback using GStreamer...
Jul 05 09:35:07 box systemd-timesyncd[1159]: Network configuration changed, trying to establish connection.
Jul 05 09:35:07 box systemd[1]: Started Streaming relay for v4l2loopback using GStreamer.
Jul 05 09:35:07 box systemd-timesyncd[1159]: Network configuration changed, trying to establish connection.
Jul 05 09:35:07 box systemd-timesyncd[1159]: Contacted time server 131.111.8.61:123 (3.nixos.pool.ntp.org).
Jul 05 09:35:08 box v4l2-relayd[47011]: Registering meta implementation 'GstCamerasrcMeta' without init function
Jul 05 09:35:08 box kernel: intel-ipu6-isys intel-ipu6-isys0: stream on hi556 12-0020
Jul 05 09:35:09 box kernel: intel-ipu6-isys intel-ipu6-isys0: stream off hi556 12-0020
```
