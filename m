Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672459;
	b=U6ksqXIf03kZFF90BrZCOlpg1Ohq0SfDseXfC14kW1poW5mOkINnw4jU/O/JmJbbswFX
	 qBOdtEdZeU+kxDKd2mbmPHTuGlXZYXkG47fSnej5WXR8Y7uRkbacx7i/y4oGwChQwx5CR
	 gYEmRP/s+v/pHuFNPbDw/BvuEV/ku6NZcBqO4UMW8w3sN/uwppNp19X55jHUZ95aEjcQG
	 1NksKMfXNm95ttBAd/FidfKZVD4zEmeYKW8o0UrTomNEYReQpUrRisDC1aHt9OMO3JZmL
	 YqD2qyzWud4PmModNWjvNGUYqIRt/AX2ChxSmCINPtTXJ6E0vZn1IGYt5rZmMQKDXVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672459;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f0YpdeySVzAbOjsNvdUCdtMg7ntREpwlH8CidKJD3ag=;
	b=mErtKwFKXgvGU9N2/VN0aqwC1mnt9puwOS8fM6aLF4/kAVc6uLA7iUDGSu9cFy9YvqiL
	 PNaJLPS4ZWbucOxrhlnLQdk15wQa49E+zAYd2C4pMiiCEBLuz2IXkvq+VXvyL19vxMtaG
	 mCmcNRVrxYeLwGg8zjyvl4N5tqUhB8WlxqqmKDshwGmY2XU7uneK+C6MNGwRAv9EO+6/I
	 PpPbd96yCMtMBTErj5560CVliwgoltG0qExzEMHnhb86bfxbKTuGB+0PHjseqIgfxlhqI
	 Sc3g2Qz7rIv4QDg3A4l3qr98SMTKTDJVLf0QFYEuvK8XvQQol2aDe7B8Fmja7tRHAJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X3QM2ovL;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72875606A69E
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 19:40:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72875606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X3QM2ovL
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1618790f8f.2
        for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 11:40:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796672458; x=1797277258; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f0YpdeySVzAbOjsNvdUCdtMg7ntREpwlH8CidKJD3ag=;
        b=X3QM2ovLOvjXSNMUdI6wTRkL2ewEkz8DFdRB8QWnEvuLIYrNPb2NpiWdTrg1z/PiaF
         9ekROkYVm7KCY5dWtvPt/UYCSEqxWkNPmIMShv9ljym/QQLkZIarqP6T5BwE/1/sYf+T
         N7atn3Yd54mV41BddUIZjuEdJA90U7vDQxz+xhE1xeC0bVM4rIcsA0JjpJR4OEmlZDyH
         ckk/7jE+Of2bJRmolInf6o2fcFYhvVef5MbRMsemsHsX6fWB8FN9E7tbRL1IdEfjL8HQ
         nxItvyDaUBi8BBvBUm0hwluG6+3NCcLmWz7X7bVYDiKWLWAIU4ELOp2rFUkfA2J+juYj
         e3Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672458; x=1797277258;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f0YpdeySVzAbOjsNvdUCdtMg7ntREpwlH8CidKJD3ag=;
        b=gs9yOug8OOGDC8O6QLZc8Kr38CFsgZs2gtM735zqnQtTRId3gM+7Da3M+tdiLyjaJX
         E8OQ+H7091/pY8avM2tMTY4iLgc/ti02r4GnDdyNB3aGuZvvPS3B9gTgqEOCGzZ0f1Lh
         Fs0mKM38Xq9V9o1QVqXm6ocLgzg6uBiLmxOqgzgv4hijxbEFeZ1WIJlViFJ3ANAlr1OH
         cDHbIrXU/bXgSr+N6ehkNlYVLjZ1kDxL7y3+DPvhm3SkLgA2AP0IjawEuK+tdZViPYwi
         aP2wc+ac6dQpblzbjCDI7OpCZX8QlPLIhr9LgpFgw69szgWk53Y9Ihy5zwRleDUM5qeD
         QTkQ==
X-Forwarded-Encrypted: i=1; AL+hErGCU9hvCTxOKXji7ACv33yhdpZUuhLUvmlKfsyLT0jQtjYs1EGTpEzFI1frSG2TS5IBhqwVNQEZZ24=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNvelyVkAVGZ7thEXsWzVDoEL4/lqmS3DVlZRj1p1OhkjAoVnW
	2A/zq6iXhL3sspLTWQayF2PwmashMEY3ssEhNT4ReQc23lW1CQp/i7dx
X-Gm-Gg: AZFdTZcZzcBPBFMCi1vckWe2V8zGivS/miQcyHDAmMCJNHCtWHUrBVQRvPKuVYsiDNI
	zg86DkAv8+JPvpGzdFObjnZI19Zhc8/2VhT76kcLc1tW9cNBxRZwXcRkpIe7Zy898nH6x9iTUCa
	w9605g8Q7tVCvR6aIsdz3HHlUKKnWgCkaedLv4IjbPikopaT6CJDMqp+vpZGaHkQXVMVCRT4ujK
	TaRIdpsZ2siezwJTvqF4e/mwbmrKir7EfTmAWBR9mV2gc1lMmEeyZX3pEVRHEZIjkyJ8Ao+ZfLq
	wa7KOkBFi4v+tESSQXAuv2NbzMXw2qQXjvZshjSsg6ZIJLzhbRkCBl7Y+NYV2erwhPriVfv1eY+
	Vrw777dbx1VZjbq1QWZpp3pDEvHj5Y1fOZKmWCH+4bp82pRmXarv7EY2MoEdyHv1YZvN6TNK1U/
	Ofmo+dDFItP1VGRRMdx0cs/W6blnpoe3IK9Dvs6iyymH/e3RRIsqaaXOnUuYMUXrfGHJ8w1dZBb
	XcpMHBZEv7wqHBhc84LK/VGUw961f7/YhXr+8mKswpAqNXhSQsRotUZM1sF1B+Dqc5FSuvTsCXu
	PireBP8gwafmCYqfrwb8rQA+vYqm5Z5s5ssTJLjC9ow/skydvepafY/LLDwLo0Ne0HwF3VjE+xu
	6PiMiEq/FW3HOGroHn/ygj05SWHptPx2PnrnK7subjfLpqkW+VTv3zRX+h/shpBFIWu9ChIcJgz
	gzgVINxd5RIJGA4d2bmq6LNte2wF58CoS+2w==
X-Received: by 2002:a5d:5f05:0:b0:4d3:ef3f:34b9 with SMTP id ffacd0b85a97d-4d3ef3f350emr19922770f8f.20.1796672457833;
        Mon, 07 Dec 2026 11:40:57 -0800 (PST)
Received: from Mac.localdomain ([188.121.20.5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41d76sm24816049f8f.23.2026.12.07.11.40.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 11:40:57 -0800 (PST)
From: Mateusz Sikora <ms1qaz@gmail.com>
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mateusz Sikora <ms1qaz@gmail.com>,
	Willy Tarreau <w@1wt.eu>
Subject: [PATCH v2 3/3] USB: serial: ch341: use more read urbs
Date: Mon,  7 Dec 2026 20:40:52 +0100
Message-ID: <20261207194052.24897-4-ms1qaz@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207194052.24897-1-ms1qaz@gmail.com>
References: <20261207194052.24897-1-ms1qaz@gmail.com>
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
for short packets. This is the same amount as cdc-acm, which uses 16
urbs of twice the endpoint size.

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

