Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745995;
	b=pwe7u4pH/vadrPn8l3+4uHHzoeyq0yE/iKbR6qwSjT6vrwpAhcD04Rwh9T22kBf9LGrJ
	 OIRoHY5WtjYNXwuCbLh6uvNPkSePOS2Xjz4jSsE1DNNmaK7L7VYzTkSy51sH9UK8HdOyK
	 9GhofERfQKPjtLwmmaB3qnrXMaAIPXKq3A9JDYEF25330e8yU58TRa6PBMfNATF8BKQpF
	 eew+8aSAdr4oKctgtF34fVWTQTDhoSDKTTX+Rms5rhwSxCpNHekoF1PDltkeiw413sMxK
	 l496zboLYGgN0YKqadccttW81Q8PXSynyacU+41ruE4IbThtb7rCzKKz4Zog8Mbhjvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yDmP5FsbnlCHt/SNXAYvLntKHpvdhxP1BmoYtc5AkGA=;
	b=ylklTqsXKSSbe6tTMM071IfLwlyKPo/GAh93EvX7yLsFP8U3EmKJXrl6cIN/k6IV1Hxp
	 jHIjULmkzlDWKFxev/WSefXj+74NCPtfp0HA4kUVSDB9Yxe1YUBxJ48O1pZ69S9717B7q
	 y71UQIx20QFB7+BJMJtRxfbYZkImi514+q15bJbFtPgpPav3mBtmzTjrukv/9E+1g2x+r
	 xlBmVOolQXpSFLoeU+DZOyTY81Fss5wGzxvIJFMBItIeEzDVA6PIJ4m1b2IMh0doiJC0X
	 7dxRun73uR1nmd/hG6al48omk8nnoo3W6iu7ioJwTm0O9Wnc1cwK4xU/Cbvrwp07zRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=amOoiJ0a;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F22EE60A2613
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 16:06:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F22EE60A2613
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=amOoiJ0a
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so5197995e9.3
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 08:06:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796745993; x=1797350793; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yDmP5FsbnlCHt/SNXAYvLntKHpvdhxP1BmoYtc5AkGA=;
        b=amOoiJ0a6EfdWD92mTgrmSOSgRDsgQ+vwPrHtLVg7/cw2jqedY6d+uFgPnShdMIjdj
         priHfcHp+lmT2qRDWnPZac73nwUjHuzSc0XutmNHPbLytviXsw+rCF7G4nKt95YSNpZa
         vRw9AQUp/7GCyeH5a3ygG9OBNRYkL8RinSRR9FOA9xPpErA0OHVXRfY6+ECXjvtdaPBZ
         oQGSh3QG/Hm1C5awzSCznNnI8qHRFdJWgq5l+ZSflYhj/9VfQJClcoB8Lv1CmMuNPCPJ
         vvOt+zJMHT5SYI3rw+ef5az2sa7CUA0On5/yfnmLnF6VkujCP1yNTqEk1403a2FJkEwt
         fZMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796745993; x=1797350793;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yDmP5FsbnlCHt/SNXAYvLntKHpvdhxP1BmoYtc5AkGA=;
        b=M4pvlSzsN1j+knk7Fkem+ABpfmFaqQ5MaaWaD7PEUEjRNgkWlDMrRgBTjzQoY8FGBI
         Ahoqotfw/grsMgfVkEuwKrW7mIioytPDl7/xU5wERc2wXPg3DDwuQME32GX5nXNOCnQS
         kHoKQOJjPFl8cZQv/kbgPa/02DwOkh3OpMZmrXwxQrjlw+O2VqjGGlPCkmM0jmChWfsF
         ayITjXeT/qLlhNTCz/tFUSKoc87REDsAVWX6jyGt9WOa0XcMz1sNC+Vb1LLQMbmZlfwl
         Rnnw8a/MBfWKtbTnub/LmZK72wkuv78RWWoEG1DzifI/IVYSzyKz+J+ad/aqp1B6eOGh
         9PIA==
X-Forwarded-Encrypted: i=1; AL+hErGw/7AoyPW08JptfkFZYd0C8soXSINHkrX6sAlPcPDeDxlRJqiyGNJjGHxDm94ohP/AA5DSPnKzhwM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8x8F+ruEZDdtyJgDLz2xQL3myEk8ovoKoUWIGILrI7yOWe9bIi
	RiD+w4JMA19wf3BssoAWEsPcbjKVfkHaUZqVEiixns4yIh+iiwUzraq/
X-Gm-Gg: AZFdTZdC8YBSWG8ek1fm3CvrXguzMh0ttd22eGvkrEnsZC1srPQkxCWI6wpJLzuTAse
	mauxuw9CJqzpNl+1rxYQJtYbncI+sJug2qfTWPIMJ/uVLSOfNV1W3FVVTrojbp+Svex5cL8vi9p
	dg7PFKgdB7X8i1StIRIlvjQPRKEubkcsPNnxQIldlXknNyv17gdOOOnJ2Fy/baOAG6OLosxktsX
	3QzXfIjMYk1Kr6mey0YNKkH6DNjOZmDF7/4rBELkJS2ug8qeFash/hIhOiRJbJW+qm5Q7j7e7Q7
	haeTQyQyAoR5NZuY5cO1Zodj6w63aOZ5Unq3224B5qT0+kvbOz9b91iMY0TS0nGGizbgCezuIC0
	UXufQ/mmu4kqZI1SCN0kjxdwlZ4W+E7yblL8iulIGydlCdwatfBlaVt40BT1nOTHvylfEu1/oqi
	5EG6JOeaUzE7rb+RIzDAJ3ITtEbTBxliV2jj8WXK0L0VdOHL6mzpsFy1UIEMVMeWanvAz11ZfPX
	BKz3tbXbF8n6o/ia8fgPbt7Du3Oo6qNZjFG2hJwEOwuw4bS1nmSSKMvAQcd5ihgP7c4cYgzitrF
	GtRyaRMhZ1brLXxagah+LGbbSuSbdajtJ/m6wSfVox2ODWLuNqW+WQkB7Q34IHfw579gFpHXsYa
	dpNWlI3kYokVnyaYIMAWoL9EfEqJmA/qDG4ecuZk83i60mKAvxgqbPYYxIRE8wGKkZTBEnvukZG
	ijNiJHx+NE8hBKuvW+G1eojnrjYp8KfLBy2Xs2p/Y=
X-Received: by 2002:a05:600c:3113:b0:4bb:5e6b:49e with SMTP id 5b1f17b1804b1-4bbeb87716bmr293689685e9.6.1796745993246;
        Tue, 08 Dec 2026 08:06:33 -0800 (PST)
Received: from Mac.localdomain ([188.121.20.5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3c0sm32739960f8f.11.2026.12.08.08.06.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 08:06:32 -0800 (PST)
From: Mateusz Sikora <ms1qaz@gmail.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Oliver Neukum <oneukum@suse.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mateusz Sikora <ms1qaz@gmail.com>,
	Willy Tarreau <w@1wt.eu>
Subject: [PATCH v3 5/5] USB: serial: ch341: use more read urbs
Date: Tue,  8 Dec 2026 17:06:26 +0100
Message-ID: <20261208160626.17200-6-ms1qaz@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208160626.17200-1-ms1qaz@gmail.com>
References: <20261208160626.17200-1-ms1qaz@gmail.com>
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

