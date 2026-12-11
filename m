Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006842;
	b=RFXIekV4+7H0Ig1i9RI77lxY+9ODO9+UTizZs4mpdaV3IiC0HM5+dDIAZ/dL0r297R3L
	 KKFSvakec+PKO/xjoh/SLjI+yxKwncx4sGfkQWWJxWPWR4mabSwLOJMW8PGNCHWbvcvfD
	 V3WWbX+8a9JLNzAVUJKI3FMb4qBt5YnHiMcYxjrJcNBvaGA4Yy5fG73DMnRTptJ6/YTFI
	 cmWCnoBvdzuXr4061NMCT7MAB5FeGEPLnJQu3JP36Vz7QQPkKRzq8677lFUZTk/a0pHyk
	 vSyYuYEhvpG0pxOHZvRoHRiAEKbY5WSQdgZNXcNAhTlxIHWMRTsI3lWkoVfcn2HC69Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yDmP5FsbnlCHt/SNXAYvLntKHpvdhxP1BmoYtc5AkGA=;
	b=SLD1+VvFKSYvCvS2B3a37uZ397jwu9xDd1b2s/PU7LfopjMMf3AoFHJGU41PlO+B7uRZ
	 01ZR0tJRicmaJyqE1vRrniciIZjnnMty0Mxgh+lu+ZlQI2lPjnfwYrjlPDAPTUT3laNSr
	 sgqx506OY+xTGxZgwRl0yspbOV6OfmeeZWRcEGKXtRyCI/mLrYyuWMhD1u+x7ThBK9DNu
	 3j8VM8/ChPFHVueW8gEeUiA0xzxHGO2lx+dPRmmdXKMYdrTEc2drUEGbzmlMgkVBoK5op
	 rqFTLAitFOGzjUu9NeoycDTKvzwXfckK7izBX+fZJv58ZiDK/FhZXonNmp5jEZY5VWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ftNEsZbG;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C89CE606A681
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 16:34:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C89CE606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ftNEsZbG
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-49412eb1474so646004f8f.3
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 08:34:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006840; x=1797611640; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yDmP5FsbnlCHt/SNXAYvLntKHpvdhxP1BmoYtc5AkGA=;
        b=ftNEsZbGp0wWZu0Kei1Fi0k7Nh4WbdDSLZMch5ONG0UDfe/LdnX97UkXa4bCiJ3wKK
         lTqZ581Mrov4UMgcOn8rkn30xr4/Bp+f1uKkLo4gfjEfMbcjb5YsqImWTD/hL9SQQZji
         F7PNd11uRbqqL20KwCyTlpXcqlpxPACgVXAMlfwJPZagpjjTzgFL1c7LMKolxlfkYq/G
         j3RGVq11e3v0wyendzi5ZPvVVvo312lqYYxSltWOlo0XFDWM0Mr3p//yqX7kP+YElSuh
         JCm0h2NPhMynjj54T4HIzpvF8wRhXBQLRMsrw3NFuO0kqwIOrei3KieLnDRLH7aOiFxR
         t+bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006840; x=1797611640;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yDmP5FsbnlCHt/SNXAYvLntKHpvdhxP1BmoYtc5AkGA=;
        b=u/2LWOhQ+zg4ZhDFMj+dJytGVjIRvlSOMXYLDCgrml+S21/Ro760QFc5mDuj6DzVyp
         GK4kdaibSOsRF3uzw6rgCHklTWdbRoSq5OoUELTLls/ySclcl6ZzRcQz1F2+hABPREIV
         IqtQs2MK3psiIQcTklkiRoeORViIv76nXEUCJIkoWNTC1o+aDbZT5D62RbGN4ihSs4GA
         5L4C7tJKg8kwO6eK5fO8VAzmsx9SUeOZDnlNMnDlzwUWm7byOKjACToLfNnPh0dvn6Bu
         MtYyW8vjlupb+PTfQfMAHOkNk6x3kAhyM9gGlLddSV7KblpFl+wUV/kQZDfD08XEyxTZ
         dz2Q==
X-Forwarded-Encrypted: i=1; AL+hErG0pKbuQIwTgo5m4/W6Ij0G+Rf8+glGEv505A21QMzsbxAf/VNTA9EkxzRrzJk2CKbRC8Tiez1YtnM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8sxGZGvo+tldBuuCdavKizqYDGw1iYGsD1LscN0i3P5ecu4ouB
	0hAUo6JrWQEmz2jxhd64M7WQ7bwk9knhotWLInY4pC9EQPuliwcew/rr
X-Gm-Gg: AZFdTZftcj5FRgw4Onoow+RWobFiA2fZpNS8zoljn1NBVh5oF6KsVYJ5Hh4FA2lRtaq
	QPG3JQa44XjM+n0LIha2cS9GN2s2NqN5zYkrfbNS1j3gXaY3cgcmtPuiE3p7C4xF63cwNQxdSUo
	f37E92S5VlwWAfCvi5TIiKcuZfCkTVOwz/y4E/jBpAfyWiUeTE7jphXvGZmS0l1KWy5UV+Esc1n
	vXh+2mm86cyhex6ZUfVHfFV+cUgxQm3V4T68oPv4WeNHsXX0JKFvKiv0CYJybqkIDOA41GOi8gj
	uCxwvaqHEz+8eNx7q1SZL9A25mgipTseAnj6iSRWLg5WFgndGLhyO11rQeIeQwF5Fp/GvwE/k8W
	cWdYCKO7xaX//u6NcsjEp+MMLMRV6p7fCgR6Mnq0J/hCz+ZHNWw7Hmyuc2lcfauAHuc2RbVPo0R
	Lmh2sOv5BzQRzzPU6I1Wm002lFztVRjpTif04ori23vlTOv+cJ9CA/KvG7mcs/kdF0KLLZIdOhz
	Bin/j7sUR56IksePCZKXq8lKhW0ETtaq2spp7JC3yTZX8Q62jIlRwmTkIZOrFtMsonzMe7Pwuy7
	3BIgWvypC85zZNIdDZtPjjXlX+xSFTC3wYn1dfee/4Ger0634r+RBhQbiCsFCXMNlB/gK+SJPeC
	Xit/HtlLorLjRHsQKIn3IjyhhNvt7g378269De3+vwcfYklEOweAKK9Xf4V0se7BKPvIr1WgOkx
	WVJC1Pwo7Q9x7Elyj6acc/NLkte6vyTd39nd+ImL+foW8eQMB0OKjES5sFOYou
X-Received: by 2002:a05:600c:470a:b0:4bc:29f5:f2d3 with SMTP id 5b1f17b1804b1-4bc29f604b1mr51258445e9.11.1797006840124;
        Fri, 11 Dec 2026 08:34:00 -0800 (PST)
Received: from Mac.localdomain ([188.121.20.5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ab67bsm47186445e9.13.2026.12.11.08.33.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 08:33:59 -0800 (PST)
From: Mateusz Sikora <ms1qaz@gmail.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Oliver Neukum <oneukum@suse.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mateusz Sikora <ms1qaz@gmail.com>,
	Willy Tarreau <w@1wt.eu>
Subject: [PATCH v4 6/6] USB: serial: ch341: use more read urbs
Date: Fri, 11 Dec 2026 17:33:51 +0100
Message-ID: <20261211163351.63686-7-ms1qaz@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261211163351.63686-1-ms1qaz@gmail.com>
References: <20261211163351.63686-1-ms1qaz@gmail.com>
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

The CH340 has 32-byte bulk endpoints so with two read urbs only 64
bytes can be in flight, which is less than 0.7 ms worth of data at
921600 baud. Characters are lost whenever the completion of a read urb
is delayed for longer than that.

This was first observed on a Raspberry Pi 4 where heavy network traffic
through a Docker bridge delayed the softirq that gives back completed
bulk-in urbs, on the CPU handling the xHCI interrupt, by up to 1.1 ms.
With six devices receiving at 921600 baud while Docker networks and
containers were created and removed in a loop for 150 seconds, the two
CH340 devices lost 392 and 398 lines of output in about 220 seconds of
recording, while a CH343 (cdc-acm) and three USB-Serial/JTAG devices on
the same hub lost nothing.

It can also be reproduced on x86 (Intel Sunrise Point xHCI) with the
same kind of load during 135 seconds of a 180 second recording. A CH340
receiving 24-byte lines then lost 335 to 436 lines per run at 921600
baud, and 681 to 703 lines at 1500000 baud. The largest gaps there
correspond to about 7 ms of data.

Using 512-byte buffers instead also avoids the loss but had to be
reverted as these devices do not send a zero-length packet when a
transfer is a multiple of the endpoint size, which could leave received
data stuck until more data arrived. See commit df7b16d1c00e ("Revert
"USB: serial: ch341: fix character loss at high transfer rates"").

Use 32 endpoint-sized read urbs instead, which gives 1 KiB of buffering
(about 11 ms at 921600 baud and 7 ms at 1500000 baud) without waiting
for short packets. This is what cdc-acm keeps queued for a device with
32-byte endpoints, 16 urbs of twice the endpoint size.

With bursts of 32 to 128 bytes followed by a pause, 512-byte buffers
held the data back for 200 to 800 ms, until a burst ended with a short
packet, while endpoint-sized urbs delivered every burst as quickly as
the stock driver.

With this, nothing was lost in the setups above, in two runs on the
Raspberry Pi and in five runs on x86 (two at 921600 baud and three at
1500000 baud), nor in three x86 runs with continuous traffic through the
bridge at 1500000 baud. With 16 urbs the x86 setup still lost 6 to 13
lines at 921600 baud and 237 to 279 lines at 1500000 baud. Note that at
1500000 baud the buffering is about the same as the largest gaps seen,
so there is little margin left at that rate.

On OHCI the host controller gives back completed urbs once per 1 ms
frame, so two 32-byte urbs limit the stock driver to 64 kB/s, less than
a continuous stream at 921600 baud. Reading such a stream from an ESP32
on an idle Allwinner A20 for 0.3 s at a time, the stock driver received
19.3 kB and this patch 27.0 kB, close to the 27.6 kB sent at that rate.

This patch and its description were drafted with an AI assistant
(Claude) and reviewed and tested by me.

Cc: Willy Tarreau <w@1wt.eu>
Signed-off-by: Mateusz Sikora <ms1qaz@gmail.com>
---
 drivers/usb/serial/ch341.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/usb/serial/ch341.c b/drivers/usb/serial/ch341.c
index 569f4aede..c9ac114b8 100644
--- a/drivers/usb/serial/ch341.c
+++ b/drivers/usb/serial/ch341.c
@@ -868,6 +868,7 @@ static struct usb_serial_driver ch341_device = {
 	},
 	.id_table          = id_table,
 	.num_ports         = 1,
+	.num_read_urbs     = 32,
 	.open              = ch341_open,
 	.dtr_rts	   = ch341_dtr_rts,
 	.carrier_raised	   = ch341_carrier_raised,
-- 
2.54.0 (Apple Git-157)

