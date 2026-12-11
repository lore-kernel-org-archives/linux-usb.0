Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006836;
	b=YpzHcmWu+M89g5WqD4os49TTL+n1zFQaaP9p9Ut94jkNnI07CxgKT81WytjxTDeb23Ny
	 YItLl8jfFkIoKngljYMHiy5ZXE6RArBc3UddmhcxhD/nkYTG9iFIZQdl8tZlP6SkCTw3x
	 T8wRGiTUfagGnTCYz74iQt8iryMjxTyg4XT828g20LgSHOG0iv7+K+HhQm8HYNvq2XpJk
	 gkCHi533Qpi/1SeBUHHN6KNX4iGrylFtAxhKs9GTitDWgmayJfUO5gT9SqRekqUZamknK
	 /CrhwodHDjmg5PnaJOkr8OFWZ1wOmBIEU4ACdVhs7eSVVcmVPRmPIWPicfKR/dAy5UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VFh0TNDchNq2mpxrbeKcsdix3Q3yUd1kgMJuoqdTBxI=;
	b=PbwF+X1IUQvjhNxMbsmpdL6OBF8wDD61MQKPJnQBZ1rkAE/I+UjgsXEtexklE+bcNys0
	 zu7KPIat3a4xwa46mfMxvE7t0BIeka6yQtSqEKEoc+w++A1FYho9MmbJPgjNr7lbD0aXY
	 wHRT5thvijUX2UA0/nVSbHrX5Wj825sloYK3UAp3krQMB/peKeQbxb+ryZ8q/sgP/W3w2
	 K4O7gX4SclOTf8GJ3ciGDWCvvNgnXkkB/s/zrWOHbkTUZFwPWPKkjG0qzWMotez0yX4BE
	 X+r2Z8A/0BlYgJmu+ZZqOh7ZuJEhL/kIWbLh8uqKIN1+XROJ3apT54zbOd/SjnhmFDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nP+PUqV8;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED030606A31D
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 16:33:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED030606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nP+PUqV8
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so10299275e9.2
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 08:33:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006834; x=1797611634; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VFh0TNDchNq2mpxrbeKcsdix3Q3yUd1kgMJuoqdTBxI=;
        b=nP+PUqV87qeelH58g+1r6yeMYTbiyrQMyBaaY5BaZgeiY4YCL0ijgr5lgHhR9lKNpx
         33EYoGmw+sPu14J2K9VSmGO7jO//fPhlahMzHYlPYiBOkIausC1KT0PMRAQ4gg6w2tmM
         6U8EpQIAg5DF201UUoIT0ZUQKEr9AulvSJnN6ChXFqIDhnDOxZcfnzy9hgnW6Iyq9ANQ
         WZRWYTYKZS/fo2vsNYTeFqctqFZCJZ1Y3R1XBOmH6ycY7Njad55Iw8N0q0L1F9fqHDar
         FNwGUZBo02P8Zd8GiOKjaBUnyO/xvrCkovYMEBBp0vWlr3JbK2yNrB2UXkJT86s5U5AK
         8K+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006834; x=1797611634;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VFh0TNDchNq2mpxrbeKcsdix3Q3yUd1kgMJuoqdTBxI=;
        b=dZeWn7lk+4kFFziFtPoKrvIu287tVl/rO01hRW2C0cfLAivBGZnTH+cCIlm7mOw7KC
         r/f9OsWpwDzTHM7PweUXBx67W7CmkQq/G6mFWtNNtFV4OVEcI8jIOBZ9/+VGjnVomfu+
         SVEDLxaZMPS+FIqxUAKR2iZfsBkMdj3mmqaag330X19QaorA5ew9IwcM1WIRkCecjfD0
         78nd1IcoZTSm6YNH0em6Saxsr2BxY/U2XkGoumGzCZyLBvPrrb/BRuFun/vyohu+yGip
         Rsj8XlnLl+1e8DqSgV3AHUq7s9YneQlk0S4UEGCQ5yRbnVbM76MxnBFaCx0amRZrLwhD
         qyHQ==
X-Forwarded-Encrypted: i=1; AL+hErE0hTEnoI/tg/YEcKFqJfkI414j3n/IMKKhCJ/2vLpj90ujUMbyKXYUhhoq2tkRpa4hV2XTMJBcYgQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8CX1FYbWxZ/Y0kIiodmmZhZ6YqkyZS+1EsLlj5kfWnCasrdkkv
	jiiwIxvYECdfhqwdbJADAMa2Uvz5ZDuakK5PTgMCMNCnhCpWor2a2ef9
X-Gm-Gg: AZFdTZdnjyaTilcvlUyragRKii62aSZ6FvhSrMDPl3UIOM6ITLXdnu3jBb9lXY3o0Ys
	XLfURDba8v0jlnYpBBbVOeAlPw0Dy3Nn6c4MlfE92A/NRZZrkye+WMVoAPLKWLkzSX6D9oczKsC
	eJRoGdsDwAi+Y5rPiK2LGdG3swUz22Zusu1tbAERtcBqri0CweuKi6/oi9Y0XgFKR5gbBRtvGym
	GkFqikSl3BxlJCt8Yn6f1Bj0MsVeS8B48cfmk/kglNOd3AqVwKee47wRrYZ9zA1pgLumS3hUFBZ
	0udd6acIpBnGAvPxij3fm2M6zPdh8hN9/6SEZtzcD1tGJFnR5Vg354sNgapkk5EJo9cCUI+QebT
	Zbl5wVEHUC4keWscauFK4F1gDb/iSBBJdRKlWJn3gt5EfN2Bwsx9RS40dHFTwBF9SFSQTKFDoOm
	yGwzH84JnGkcoyiugzcDN3wCDjK78zKshPq7akpc/gvVcG0+B7UqwZg9//AfCwF6HUaZq3XhXYB
	dz0LVy61217xMFg/QbzxwJunrnBgD2hQOqG1P+RM+n6YScLEU3uVw3/1mV9EM3UK/wUAVe5erU2
	j+nscMLiSrdSkH6Teai6CEKprXv3Llz6WgvgYL0G9RbQ6aJzig742Dce7lod5X2j/8W9B3uNG/a
	JN/2l0iXzD/v+oMLkl7yXQj5UntrBrQ3bdoEV+OCY5Vu42cKh32BKFVBLfd5gdW3hVfDH1J3Phs
	tKOSHOcBzIACxEXlsOnUTVlXqJ53USgMGZ/myDZyU=
X-Received: by 2002:a05:600c:354b:b0:4bb:679a:86ee with SMTP id 5b1f17b1804b1-4bc27a4e4c5mr62994745e9.29.1797006833995;
        Fri, 11 Dec 2026 08:33:53 -0800 (PST)
Received: from Mac.localdomain ([188.121.20.5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ab67bsm47186445e9.13.2026.12.11.08.33.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 08:33:53 -0800 (PST)
From: Mateusz Sikora <ms1qaz@gmail.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Oliver Neukum <oneukum@suse.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mateusz Sikora <ms1qaz@gmail.com>
Subject: [PATCH v4 0/6] USB: serial: ch341: fix character loss at high line speeds
Date: Fri, 11 Dec 2026 17:33:45 +0100
Message-ID: <20261211163351.63686-1-ms1qaz@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The CH340 has 32-byte bulk endpoints and with the two read urbs used by
the generic implementation it loses characters at 921600 baud as soon as
completion of the read urbs is delayed by more than about 0.7 ms. Two
endpoint-sized urbs, 64 bytes, are far less than what other drivers keep
queued: 1 KiB or more for cdc-acm, 1 KiB for ftdi_sio and 512 bytes for
cp210x and pl2303.

Willy's earlier fix, which used 512-byte buffers, had to be reverted as
these devices do not send zero-length packets [1]. This series instead
lets drivers use more read urbs and makes ch341 use 32 endpoint-sized
ones, 1 KiB in all, each still completing with every packet. WCH's own
out-of-tree driver [2] also reads in endpoint-sized urbs, four of them.
So that closing a port and suspending the device do not get much slower
with 32 urbs, it first adds helpers to usbcore that stop several urbs
together, and uses them in usb-serial and in cdc-acm, which gets faster
too.

I found this on a Raspberry Pi 4 (6.18.50) recording ESP32 boards at
921600 baud, and reproduced it on an x86 laptop (Ubuntu's 7.0 kernel),
both with the in-tree xhci-hcd, by creating and removing Docker networks
and containers in a loop; on x86 the largest gaps correspond to about
7 ms of data. Lines lost by a CH340 receiving 24-byte lines, per run
(about 220 seconds on the Pi, with two CH340 devices in each run and two
runs with 32 urbs, and 180 seconds on x86):

                    stock      16 urbs    32 urbs
  RPi 4, 921600     392, 398   -          0, 0, 0, 0
  x86, 921600       436, 335   13, 6      0, 0
  x86, 1500000      703, 681   237, 279   0, 0, 0

With continuous iperf3 traffic through the bridge instead, x86 at
1500000 baud lost 74 to 127 lines per run with the stock driver and
nothing in three runs with 32 urbs. 1 KiB lasts about 7 ms at that rate,
so there is little margin left there. No read urb completed with -EPIPE
in these runs, so this is unrelated to the stalls reported in [3].

Bursts of 32 to 128 bytes followed by a pause were held back for 200 to
800 ms with 512-byte buffers, while this series delivered every burst as
quickly as the stock driver.

Hardware flow control is no option on these boards either: the CH340 is
soldered on, and its RTS output drives the ESP32's reset through the
auto-reset circuit, so with CRTSCTS set on a LOLIN32 the board was held
in reset.

The series is built on top of usb-next with W=1 for x86_64 and i386
without warnings. The loss measurements above ran with patches 5 and 6
applied to the 6.18.50 (Pi) and 7.0 (x86) kernels. The close and
suspend times in the descriptions of patches 3 and 4 were measured with
v3 on 7.0 (x86) and 6.18.66 (Allwinner A20), with the usbcore helpers
copied into the modules, as usbcore is built in on these machines
(unlinking with usb_unlink_urb(), as usb_hcd_unlink_urb() is not
exported). The "32, one by one" column of patch 4 was measured with v1.

For this version I also booted usb-next itself on the x86 laptop
(Intel xHCI), with Ubuntu's configuration trimmed by localmodconfig:
without the series, with v3 and with v4, so that the helpers ran from
usbcore. Median time in ms spent in usb_serial_generic_close() and
acm_port_shutdown() over 30 closes, for each of two rounds, and in
usb_dev_suspend() over 10 suspends (s2idle) with both ports open and
the CH340 receiving at 921600 baud:

                            stock        v3           v4
  close, CH340 idle         0.31 0.35    1.08 1.09    1.28 1.01
  close, CH340 receiving    0.22 0.24    0.58 0.60    0.63 0.45
  close, ESP32-C3           2.81 3.12    0.74 0.82    0.67 0.68
  suspend, CH340            0.22         0.23         0.23
  suspend, ESP32-C3         2.35         0.41         0.38

Closing the CH340 takes about 1 ms instead of 0.3 ms, against about
5 ms when its 32 urbs are killed one at a time (patch 4).

There were no kernel warnings, and the CH340 kept receiving through the
suspends without read errors with all three kernels.

The series also ran in QEMU, built from usb-next with KASAN, lockdep
and DEBUG_ATOMIC_SLEEP, with the same CH340 and ESP32-C3 passed through
behind emulated xHCI and UHCI controllers. Opening and closing both
ports, closing while receiving, runtime suspend and disconnecting with
the ports open gave no warnings in 6 runs with v4, nor did 8 runs that
disconnect and reconnect both devices with their ports open five times
each; all 40 of those disconnects went through. Earlier versions gave
no warnings in 30 such runs and 18 shorter ones. A later stty sometimes
hung in set_termios() waiting for output to drain, with and without the
series, so I don't think it is related.

Patches 3 and 4 use the helpers added by patch 2, so the series needs
to go through one tree, or patches 1 to 3 (usbcore and cdc-acm) first.
It is based on usb-next of the usb-serial tree.

Changes in v4
 - Move the wait of usb_kill_urb() and usb_poison_urb() into a helper,
   usb_wait_urb_idle() (new patch 1), as Oliver suggested [8]. It is
   static; I can export it if drivers should have it.
 - Unlink the urbs from the last one in the array to the first, as
   usb_kill_anchored_urbs() does, as Alan asked [9]. The kernel-doc
   says that this is exact only if the urbs were submitted in array
   order, which Alan agreed to [10].
 - Wait for the urbs with that helper instead of calling usb_kill_urb()
   for each, which unlinked them a second time, as sashiko pointed
   out [11].
 - Patches 3 to 6 are unchanged.

Changes in v3 (patch numbers of v3)
 - Add usb_kill_urbs() and usb_poison_urbs() to usbcore, which block and
   unlink all urbs of an array before waiting for each (new patch 1), as
   Oliver suggested [5]. They unlink with -ENOENT, as usb_kill_urb()
   does, so completion handlers see the same status. Blocking first also
   closes the window sashiko pointed out on v2 [6], which I could not
   make show up in a measurement.
 - Use them for the 16 read urbs of cdc-acm (new patch 2), as Oliver
   asked [7]. Closing an ESP32-C3's USB-Serial/JTAG port now spends
   2.0 ms instead of 17.0 ms stopping urbs on OHCI, and 0.37 ms instead
   of 1.6 ms on xHCI.
 - Use them in usb-serial (patch 3) instead of the open-coded loops of
   v2's patch 2, with numbers that include closes while receiving.
 - The description of patch 5 adds that on OHCI the stock driver cannot
   receive more than 64 kB/s, less than a continuous stream at 921600
   baud.
 - Patch 4 is unchanged.

Changes in v2 (patch numbers of v2)
 - Unlink the read urbs before killing or poisoning them (new patch 2).
   Sashiko asked on v1 whether 32 read urbs make close and suspend
   slower [4]. They do, as each urb is cancelled and waited for in turn.
   Time in ms for a CH340, median and maximum, spent in
   usb_serial_generic_close() and, with the port open during s2idle, in
   usb_dev_suspend():

                          stock, 2 urbs  v1, 32 urbs   v2, 32 urbs
     close, xHCI (Intel)  0.46  0.61     4.7   7.1     1.1   2.2
     close, EHCI (A20)    3.3   6.5      14    27      3.3   3.4
     close, OHCI (A20)    2.0   2.0      32    32      1.1   1.2
     suspend, xHCI        0.24  1.0      3.8   5.4     0.26  0.40

 - Patches 1 and 3 are unchanged.

v3: https://lore.kernel.org/all/20261208160626.17200-1-ms1qaz@gmail.com/
v2: https://lore.kernel.org/all/20261207194052.24897-1-ms1qaz@gmail.com/
v1: https://lore.kernel.org/all/20261206001844.14858-1-ms1qaz@gmail.com/

I used an AI assistant (Claude) to help track the problem down and to
draft the patches and descriptions. I've reviewed and tested them
myself.

[1] https://lore.kernel.org/all/20210824121926.19311-1-johan@kernel.org/
[2] https://github.com/WCHSoftGroup/ch341ser_linux
[3] https://lore.kernel.org/all/CA+ycdsQ-k3ZnN9t9x4AeVRPgmT2eFWkOzHVChbaPY0ogJEcO6A@mail.gmail.com/
[4] https://lore.kernel.org/all/20261206001844.14858-3-ms1qaz@gmail.com/T/#u
[5] https://lore.kernel.org/all/e6c831b7-f297-4548-bdec-8771a97d173f@suse.com/
[6] https://lore.kernel.org/all/20261207194052.24897-3-ms1qaz@gmail.com/T/#u
[7] https://lore.kernel.org/all/b732ea2b-bcb8-4c69-b325-1474a1cc745a@suse.com/
[8] https://lore.kernel.org/all/a784585a-c166-4c52-b934-d39315d94ab1@suse.com/
[9] https://lore.kernel.org/all/981d4d69-7636-48d7-818e-3968f17fe290@rowland.harvard.edu/
[10] https://lore.kernel.org/all/ca31fc3d-db0e-4fc7-a9a6-674e33ac7d56@rowland.harvard.edu/
[11] https://lore.kernel.org/all/sashiko-outbox-257026@kernel.org/

Mateusz

Mateusz Sikora (6):
  USB: core: factor out waiting for an urb to become idle
  USB: core: add helpers to kill and poison several urbs at once
  USB: cdc-acm: poison the read urbs together
  USB: serial: kill and poison the read urbs together
  USB: serial: allow drivers to use more read urbs
  USB: serial: ch341: use more read urbs

 Documentation/driver-api/usb/URB.rst |  11 +++
 drivers/usb/class/cdc-acm.c          |   3 +-
 drivers/usb/core/urb.c               | 101 ++++++++++++++++++++++++++-
 drivers/usb/serial/ch341.c           |   1 +
 drivers/usb/serial/generic.c         |   6 +-
 drivers/usb/serial/usb-serial.c      |  16 ++++-
 include/linux/usb.h                  |   2 +
 include/linux/usb/serial.h           |  10 ++-
 8 files changed, 137 insertions(+), 13 deletions(-)


base-commit: f5fd97d3c99ff17af9ab045d5a007fea4e922767
-- 
2.54.0 (Apple Git-157)

