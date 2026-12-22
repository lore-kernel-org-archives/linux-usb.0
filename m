Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962263;
	b=ry1XCkoO4R+y2jPb/gRYg7yh9AyFJYNG7YFgfleJ48ESChnE5gs8YT70Q8Z6rUgp6Iwt
	 unE/8J6jqWTzy2gVyBKLAo9FugBdg73qCCaT1TuNSoPwuRs93kUHHBrCVk0ikA5FjA8CE
	 N8XBepr8JxNZw+n7Wb9lZ5tRI/R+gaOmYzxsmpQ1lq1csD6jhhXxp3yuk/JU69VgDV+dM
	 eCs3nhLhBH1ikhsP7zniKXi2xlBZ6QzfB+dx7rMV/ulx3J/phwKmsnKSi6ZvbWY7nWqt0
	 ffvUSLHfaP/Z4MyvsPsxgnr7p5YNz/pjWg5cs7gIGkpmcIT3+LF2A9uksv/coLxsEIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v/zAPwvVgY+F5LHHMP6PczquvTcikfZnF0qO5nYlyK0=;
	b=xpPno+ZgkOmp+oc3c5oHfQzuShm0LUZtm/qzBjYL47oeFMl9aGY4b+QMwAiQDXuyXfpO
	 CH2F9fQVIOkN5YNQ5c1cNWHuJMb6/ngKxHUvtm50eGqyamUc8UpB524qQN6WVI872U37R
	 iAQt+FBhAo9TKtsKVrYJE7LMldh3WwquS7Rv7x6Pq6mO5+tUFg4mfU0c7Z1LgW0uwBhji
	 v86dcIaqd9RbjcZrOxxVX2Asociyb79loKtrGSu6urpbn9/e04or/bctUUhTsKeuyNygg
	 vWsFfYFF9TZzoOagcHqI/JHW5ndXz5/SViw7Rm2gekfppRjlyICkYbObZs7SQ3/llBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tx9M9GPx;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87522606A6BC
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 17:57:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87522606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tx9M9GPx
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4eeeb4fbd5aso651788f8f.0
        for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 09:57:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797962262; x=1798567062; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v/zAPwvVgY+F5LHHMP6PczquvTcikfZnF0qO5nYlyK0=;
        b=tx9M9GPxRH1r9bEYGZqTGj13WIX9bbXATB9iUCIQI/px9mrrytQbd9uWsOfdBR4GL9
         oMCrLpXn5gOhWwtGbI61Fsydn+wEnu/1ihbOn6G432W2n4IV7jiOSv6mqlK1vrCkplaj
         qSxjM2wldi6g5itRNG72n2g49ScOLPTqtT/RobWdDS2ggx2pWUm2NCto3DNCi/g18YA6
         4yJo7eWcYaQEO2/4Z5EIHzRG9wvA7F6vgm74SrDM6yMdLFf7ycYKHCpR4icFWKt5Sqps
         Q7nroRQdqNZD0ldSXjtUNY4NUJ/l+qPPzuni9Pm+YMo5WvTGUFO8vGwvLaO3jwDoZisZ
         5pqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962262; x=1798567062;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v/zAPwvVgY+F5LHHMP6PczquvTcikfZnF0qO5nYlyK0=;
        b=HYltrU5QIqyzwWQYnesDW+9H1PSv9WrJPCh1ifva7hPHAMHiZUbE77RgMw9YgrpCHX
         RuYMspJcpBiBXng9tHcE8IUB1BDhjR0Fx3FavnrTdMcQlsi/TX+QqbyczeWXKXxsxWmZ
         f0Gg6kJYyGfHhdAXe+9Hg3MsNbgC6GJcLGLU60RehaaWqvBeC0RDHsWSqnptzwt6V9+R
         Go5hYkByN4nMlLBrXwRPhXLppgO/c44Vv/rCkd7xntvG48Aevma7551ygAGkLKXwS5gF
         cWfC67MOsrnToT9sK3EmGW7KYrXW6RFe+/Wol/ZFTLmwLjJhm/0GUP6d9i1U70LvgFOf
         8x+Q==
X-Forwarded-Encrypted: i=1; AL+hErGV5IPSQdVWzS/WVpgbQ+1WnqSyrr5eA77Lj1mXlPrNthfBuMdL1j4G0S0QqpeeWv4ucT6lGuL7A6Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBPSVRJ7703vR+hGkeRGQ56k2s2o14S2TFfWXLeXhpoMr6/XPi
	PXn32BOFOS4/T+I/VjDF/1gV+PsgeB0QA40myw98dgP2OogJ+oD+kEE5
X-Gm-Gg: AZFdTZc6DUvsaOtRcUckMhuDfMZJICrlmbBiTeHH93T21+C1+KIhRLiKdcZq1qijU3N
	ATnZLls0gMadbVRE97eLqik0hYNPPEbTxmVLSJUHiaSi/a9bDbKF9sOF7xt6uHoV6cYGad7/5my
	DU9cx64aiKGTyIAb9QIBVzqPfQDI+oajIt+wN2SWHEzjb4d7BoXrVAMVpc1XQMNp9737RI9wLjU
	I7Adgd65/bLLrLkdehwK/FqZkT3ItvK0Z/253IcWtE5F7WkBY5yo5vJHdOc5yjf4kCPVg1IEQVW
	DEXkzVX3D88+BtF8Iq7HQdJRnLS9P7zvUTsCvw42qrk20mmQv+PN/bW1ayDg9h0BBYAoAaGOLif
	1+wE7y3n+ijnMnBJYW0upLSFyQEQHRVyaIKcjqQ8xnAes796FwRpI775OOKLL4u0lW0yP4Z8dg1
	kh8qUb1qmxt7T1XP6kUVlGQSybVB2j261BQS8SeFyxs80xkzFKutZdoimCVWaxfCcFI2KJ5/+d8
	wXPS/jU0APPW9YqzEM9jTKHgo5pF/2QaTrO/PF7sb7MnAL6MkPWaEZ1GgEwVvTbaOEt40QPj7or
	tWYKBupPlNQEL5CPFQ39k9HffWNGgadE7SevWbZmh51QKjWkFa8PJ85Xh8XYFr0AppjLw3Y6tm1
	M8SsDFEFKYnHyFxl1sc7iLNDUUFoGJWqmJer2+qs+iGii0NaU77I888yLpPyRny82SAJJ1y8Ill
	+38SG1vf2RsHo0J0Zizt2ICjpHZ7GqvnjpLxmHOo5Kk2p3OZY6IT6LkXjHemcK
X-Received: by 2002:a05:6000:3113:b0:4ef:f876:986a with SMTP id ffacd0b85a97d-4f00dbfa038mr5624976f8f.49.1797962262005;
        Tue, 22 Dec 2026 09:57:42 -0800 (PST)
Received: from Mac.localdomain ([188.121.20.5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8a077ccsm8663347f8f.26.2026.12.22.09.57.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 09:57:41 -0800 (PST)
From: Mateusz Sikora <ms1qaz@gmail.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Oliver Neukum <oneukum@suse.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	Michal Pecio <michal.pecio@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mateusz Sikora <ms1qaz@gmail.com>,
	Willy Tarreau <w@1wt.eu>
Subject: [PATCH v5 7/7] USB: serial: ch341: use more read urbs
Date: Tue, 22 Dec 2026 18:57:32 +0100
Message-ID: <20261222175732.58496-8-ms1qaz@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261222175732.58496-1-ms1qaz@gmail.com>
References: <20261222175732.58496-1-ms1qaz@gmail.com>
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

On OHCI the host controller reports completed transfers once per 1 ms
frame, so two 32-byte urbs limit the stock driver to 64 kB/s, less than
a continuous stream at 921600 baud. Reading such a stream from an ESP32
on an idle Allwinner A20 for 0.3 s at a time, the stock driver received
19.3 kB and this patch 27.0 kB, close to the 27.6 kB sent at that rate.

An AI assistant (Claude) helped track down the cause and draft this
patch and its description, which I reviewed and tested.

Cc: Willy Tarreau <w@1wt.eu>
Signed-off-by: Mateusz Sikora <ms1qaz@gmail.com>
---
 drivers/usb/serial/ch341.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/usb/serial/ch341.c b/drivers/usb/serial/ch341.c
index e1b417c80..976fbe8c1 100644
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

