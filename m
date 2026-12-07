Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672456;
	b=tHzNLtNnF2XTIWmDPO+22hOcKK8PugQB8Z9Nbfrq8eh+z8gV4Uxkr93Lzbbr0whVcZbA
	 Xj2Kkc5lvSAeNnD2Np1Z3fd4Sftoed/Ie630sHydq0EBH8TzJO+uR21OL+5qmBB4Fr9WX
	 M985/HcEWWmULcG2UECrj9oL6R+1WrMbSTuh3Uq2APkzhyaXKw4oMVJM6ZiFw6QwU1Bl9
	 sYwV11QVS/W2sLM3j3fo5GpbOyKazqmTigSMX6J/XB/eNSjp8MNH5Jv8+MhBRTqs/+vK5
	 93nj2WTxXMQ7wIpfLUjZru9nM4Y0on6E38yqq3ENjwt5QIjZ2D7Butq8oi9AiKwveww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uqV5BtY0vQkePIfBl4s4x4vVi76940f73e9F5StjxD4=;
	b=jW7UfFmind5Y7MuTvymBSm44ballPifomAmFmzphpBiBLSvyCb7Waz1pUujNnzvdpyvc
	 TDq76JjbHYKDC1FOJgWRbv1Fdmbr/0rCRyntJndiVuKXsXRpgpH2z2c5ixjXTm+FNbtt0
	 l/psE12E33pVc2K9kqD1sB++NBMwLlnT9mBhT635LmuI+e+5vzARBo1iowKqlTRupVTWe
	 PrzIdDrCfNuQAx58On8Lmtoa9q+M/rD6tP2UlPiXvNrZpxrJFC9JJhryE/+5wkJQUkmOT
	 pwBzN0rnOtDTkiIeukbOuBlBZ9S8DoJt+uAbpyOP7xdM7gMpsVBfKruxi7aIAQDJcgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OpottGSt;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BB87606A31D
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 19:40:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BB87606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OpottGSt
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-492690dd5daso2722509f8f.1
        for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 11:40:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796672454; x=1797277254; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uqV5BtY0vQkePIfBl4s4x4vVi76940f73e9F5StjxD4=;
        b=OpottGSt+BdvzbYbzQKKF/psN4TVMClZK3d0gCp/lgN3e7TDm76jx/U4pUl+e/oi4+
         DXfJDOnEnjIEf/qgHY9t8ktkN1gVsuH+MEXBpmP5eJA08W+IRrWJsEmURd7Sql406Lrs
         3Ttmiutv5DCyvQ5ZEainNeJSVfELC9yfii7nl5b0m8aLdppd/DA/N1nEV9iydpIfUo8h
         2re0RBVU8PKIJTCfvEH8Or8QSGHxw6vePRqcRW4tICZAxrSPYUNc4ptF/ulAOWpu8rqv
         mGY9+VJYk9kXMKZA4Y5KW9QJEnU0IrODrtrqWR/AwNb0b+XlJ2G+RsPAfged1Rzp2pGy
         4b0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672454; x=1797277254;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uqV5BtY0vQkePIfBl4s4x4vVi76940f73e9F5StjxD4=;
        b=zkccTz8JhKIXHkso6eYtF8fwmfYaBdcR5W/rLLcMBOFWQRsMSZajYwTmINXLxVSms0
         4fLvwk00ol4tVsVcnkb7gfGVnnTseBPFKdZ6WbjN5jjHT8HOadSo3o070uXpJkKVjEnP
         o9R7FZ30ddjf5MXTYL+N4mfptdgyJJqhjHiusCzOs96T1Z7JFk0xs0LU3mW9NKRcE7Lm
         f2ATdNdvWj5yYs3Q0dkZ/6TIOmBRYUPV19XJxZTEZF2UXoa7IrrOO2xPzq4Wasa4si3H
         SAYz36xmk9bPY5bnP45w8jD07HcyW45AgIvaA58I+meMUMDFgRTqXblw6nv7PJgTF+GJ
         es8A==
X-Forwarded-Encrypted: i=1; AL+hErEMuryvBDbXNNaZDFbvKh5k/INhu6yjZnFeoRx/N3PDel5Il4oysKiJPe9wSZ67TnsI3GZ3M2aNbqM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSDXwODP1+1nk10LY01v9Jf8J3seuSzDzL/4L3RPj0MGb6SlmA
	Mv7Htg2lqSUAdMN6+LLzK4j/YtwDVgs0Ol0H1fy9thq0oZdPb/hRY6Li
X-Gm-Gg: AZFdTZdQ3ji3fHLmT0yiZAI1zlxnFlEi0M9k0GBRwtn9vw05O1fQxIog5wqC67DaFvd
	8/lpDEc19EsL7ydGWfY1TmZdJ5GVa6W91m4BNg8tt4gR5GverUrvqCL5EjshvnIUztW+MkEOMAB
	E/yE7oMDdw5vFYXurnz9p+ydsZRXF1Akg+UyPzrt1VGY4QoYnSYCmH+ieuCmMjftFkh0/kuu+gr
	0zrmZqiK/1DuSlh6AZ6xTxTFpNHdNwuIR+0mwMGdlJADYii0EojIZ2K3aCRtIc9C2IPav+Lo8Dh
	EWquuN7X3FkmcVjmtgBTIr85Diywq5TeeIwFfcvgnvVvMh7UyMP6xscN+mDlPKiu5PpzEeGGgZq
	wwqBV863ALZQhhAvYVtxyX5gjFGEL3s1eneXrTT1FE2ziPnC09Aj6ZHON4tMUsrho5pJ3VlqZ/n
	O/cbPAGKBH9eLvhGK06Y52ggcMBungfiXS15Bb/zxbZ9jtiMsUO46stx8WZEICLsL8KAQBgbGb6
	A3aOMhKm5m6MjpOSxP02GFW7sUVZjlVbBAJCGegeL2DC7MK7Ft+yEJ09ip0sdzB5GiTlUueJYRB
	kXWKlS9FdzI0WK6U6ayZpDef/BhlHXtEjMpdI5b4odbqfIQEHee8my5B3HF+hdLEz9fghE6BQ70
	WpnB29gVnTZDqdKVGSkxBEOlD9aT4qSSgCjUPQ5j6PC6AiCYyuLmpVlEDXwqyk0nA1WN7mpoyM8
	IVe1CdES0LrGfoGvOCRLK3wGcGisZ6G7/Y3Q==
X-Received: by 2002:a05:6000:4517:b0:4ac:f59:60de with SMTP id ffacd0b85a97d-4d1e909a659mr15958941f8f.18.1796672454445;
        Mon, 07 Dec 2026 11:40:54 -0800 (PST)
Received: from Mac.localdomain ([188.121.20.5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41d76sm24816049f8f.23.2026.12.07.11.40.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 11:40:54 -0800 (PST)
From: Mateusz Sikora <ms1qaz@gmail.com>
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mateusz Sikora <ms1qaz@gmail.com>
Subject: [PATCH v2 0/3] USB: serial: ch341: fix character loss at high line speeds
Date: Mon,  7 Dec 2026 20:40:49 +0100
Message-ID: <20261207194052.24897-1-ms1qaz@gmail.com>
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
ones, 1 KiB in all, each still completing with every packet, and
unlinks the read urbs together before killing them so that closing a
port and suspending the device do not get slower. WCH's own
out-of-tree driver [2] also reads in endpoint-sized urbs, four of them.

I found this on a Raspberry Pi 4 (6.18.50) recording ESP32 boards at
921600 baud, and reproduced it on an x86 laptop (Ubuntu's 7.0 kernel),
both with the in-tree xhci-hcd, by creating and removing Docker networks
and containers in a loop; on x86 the largest gaps correspond to about
7 ms of data. Lines lost by a CH340 receiving 24-byte lines, per run
(about 220 seconds on the Pi, with two CH340 devices in each run and two
runs with 32 urbs, and 180 seconds on x86):

                    stock      16 urbs    32 urbs
  RPi 4, 921600     392, 398   -          0, 0 / 0, 0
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
without warnings, and the tests ran with the same changes applied to the
6.18 and 7.0 kernels. I can share the test firmware and scripts if that
helps.

Changes in v2
 - Unlink the read urbs before killing or poisoning them (new patch 2).
   Sashiko asked on v1 whether 32 read urbs make close and suspend
   slower [4]. They do, as each urb is cancelled and waited for in turn.
   Time in ms for a CH340, median and maximum, spent in
   usb_serial_generic_close() and, with the port open during s2idle, in
   usb_dev_suspend() (details in patch 2):

                          stock, 2 urbs  v1, 32 urbs   v2, 32 urbs
     close, xHCI (Intel)  0.46  0.61     4.7   7.1     1.1   2.2
     close, EHCI (A20)    3.3   6.5      14    27      3.3   3.4
     close, OHCI (A20)    2.0   2.0      32    32      1.1   1.2
     suspend, xHCI        0.24  1.0      3.8   5.4     0.26  0.40

 - Patches 1 and 3 are unchanged.

v1: https://lore.kernel.org/all/20261206001844.14858-1-ms1qaz@gmail.com/

I used an AI assistant (Claude) to help track the problem down and to
draft the patches and descriptions. I've reviewed and tested them
myself.

[1] https://lore.kernel.org/all/20210824121926.19311-1-johan@kernel.org/
[2] https://github.com/WCHSoftGroup/ch341ser_linux
[3] https://lore.kernel.org/all/CA+ycdsQ-k3ZnN9t9x4AeVRPgmT2eFWkOzHVChbaPY0ogJEcO6A@mail.gmail.com/
[4] https://lore.kernel.org/all/20261206001844.14858-3-ms1qaz@gmail.com/T/#u

Mateusz

Mateusz Sikora (3):
  USB: serial: allow drivers to use more read urbs
  USB: serial: unlink read urbs before killing them
  USB: serial: ch341: use more read urbs

 drivers/usb/serial/ch341.c      |  1 +
 drivers/usb/serial/generic.c    |  3 +++
 drivers/usb/serial/usb-serial.c | 16 +++++++++++++++-
 include/linux/usb/serial.h      | 10 ++++++++--
 4 files changed, 27 insertions(+), 3 deletions(-)

-- 
2.54.0 (Apple Git-157)

