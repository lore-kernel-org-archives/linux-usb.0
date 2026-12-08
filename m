Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749055;
	b=UpIv9csI78YeCdjhGPNTLMXzSa9l+4kQSSG3yRt4I7JQSiTyuonn3smxiQWoraWoLG8Z
	 2xZ5LprJHQmrBg/VcUrjl4kE6kZffEUnP1AajAGyaLZ9leUstzpHTcHGrAfc0g2bb78mo
	 y+0y5ehNZcW5mAUa5wOa0sGipUsnKQDmwvcz3p4V+IrtrtkDhbUC7RZPVjL0Sy2R/uaZ8
	 3E8oYKqdIhqIInmbodDrH8iWm+egGYYBuOFqJZfgXxAaM5K3LRC/zN3C9K6FOegRZXfsw
	 OQWYZaDFwyrKPB3n7bPjrYw5VfNNu4ceQ4e4vYpsDqUhb6wonY+DNBLGqWM1KQ+QKYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749055;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vBN8iuddt+4ZhqdDPgoY3OQ1uvfS4G9KU9qCaUPKLcM=;
	b=YkHt7porFlNii2x1V0gEf2srTR2/fEme0usGBH91mERE46JtGW3UtT0zv7wcmlUrnhBI
	 TMV6+2Uid+I4B2Fv7Jk7055TtWkt2sBwzBKJ9HJGtIB5ZaY8KqLgd5fUd2c3E8GSHPCMA
	 TppXdU/ntw0sHsk7JGPalIadudLaBrjoJrlkwz23gEN4aJV7BAevw6eEsmU042Oe4qdnD
	 8WjQZ5iz+4XA9wWmRugmgWSx8KnmLdwpCibpC1UV59ZakeXiM1FgDS8qrRP33kIqN6KA+
	 PwWJCnk7y4FQkBCjMRf+5T2eYz/Uwog2yDhorm8/fhBv28zJl3GXMa+Yc7gofJT/eBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tlREFqZj;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 521DF606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 16:57:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 521DF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tlREFqZj
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce14634f546so1056088a12.2
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 08:57:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749055; x=1797353855; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vBN8iuddt+4ZhqdDPgoY3OQ1uvfS4G9KU9qCaUPKLcM=;
        b=tlREFqZjTjDyLnI0/J9dyLK2+MHKrDs90Ln+ywiBcUO6hvdrFEvXRSlhNC7MmlXnfJ
         Q2DAF/pkywzYp5d3aMrtbicpLk47wF0k6t9ca4U9eZihQxpCYqFP6vIqonKO2CfH/iyS
         hOSwNmhnJXv87Xt7PeBgtpkWY8iRYyRJ8xuQTgY4463J4nP/Udzv7SOdFLWKZSBW+Q16
         oIIAIvZ94VQk8uEcap/ROxLp4KM3RIMaExAO5AX1p3ZUHfJtcX7rLybbK0x6B4vlDfxt
         A3Tns9VP3PK+Zd+UfEbTQSH0qDFzMB7kldPR1K7yJaAbBRi747RVhOInggEC7y4/VPBm
         8Hlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749055; x=1797353855;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vBN8iuddt+4ZhqdDPgoY3OQ1uvfS4G9KU9qCaUPKLcM=;
        b=WwjIdfR0LFgfLznN4Ob61aHcciMJJ+Ljal6pxkc3V/6rtrnpU1TvsYPSwi3bCuE6h2
         cXoDgJQ1+T0+4T1bGY7+vUyuySHbhZgs3o9tcxW4qv+VUwe9ovIf9uDcZGE3SwoePnYh
         2JlKsTK5FP5aVaXQmwr6bSkyu7bdalkF+arqCy5Xq2UAB1BpQV7P+JyIjHk7gf4m7s+I
         sV2piZpCV4esVy9wl2sEBjfgEEFDX6qtSPv4nFpXNtdKWeWtt5bLKJrVGIQ9rW8qH9TS
         yuAcj16NWfEVTUJNdBduYX1C+8Sqz1qx55/iL5q/bSbSVoZ9kpr0tJh8VrrLMo7ufe3s
         Htig==
X-Forwarded-Encrypted: i=1; AL+hErF3mKapsRMGsktBWhgjIQtSLilakan42C0jZT4JlfOdGOTKNp+rG7jpqjmXG76AVExahqwyTq/FQbE=@vger.kernel.org
X-Gm-Message-State: APuU4Z90UdDrTMABGawMfTWj3khbs8bNLUnYqMBSxI40OrlrK0UwHjQ/
	ei0AlG1DLsu3CmW/Aftn5ROB3KIyEznabv+IjPo9zotYQCmhmT//qbkc
X-Gm-Gg: AZFdTZeDg78k0NIn/OKGhhw4mllr663dWkEajjo16XZsohqyJje5YbVt+HD+NsqXGJB
	x5WGSbL3pDRS1GQhBnQMZPEYNDt0wJ9v3CAv8wnDk3Met1Xp9hBEPfXuo3rFhKKONMVlLcxdYcq
	Q+hFoVhiPM48Oi3TI7kB2GHVFf35UNozDwDZoTssSq8h7/PZXWub/eBfQ6MbSxY0cbEODud7ImA
	1TYpVoF+3qGVbk4d9lCvUCSq3K769hN4kliEwwTM1H2J2OzGrJj+0viA899YAAn2xFKKMRDiF7D
	qPvBzOTflTYyXZDYW2ehm+j5s21YroAn75qQWxb7NZ1WEUmT8fV3a9AoBkJOzrV+moXmmO6C/9v
	hc7S/lpwZBC6Mq3wDWIig/JOCAP/NKaiQe24ORAYpL3JEgXTIe75/2A+74VCkzVapXvZFj0H2gK
	IqHRRuJfOgig4dBQFplK7xeIVmKeSlP4GGVZIvngp07aE5T7t2xy8LIXYy3P2xiTtLdrOY6h3O3
	vYkEBvHnfn/3pwS6lR0HiMYvKPWCZltmUBXUTYvkg/mH2p3pBzsTq74L4DTI5PCCJmxlcpc09Bd
	xK1vSFi7IJeRlT9Y+1c=
X-Received: by 2002:a05:6a21:38f:b0:3e2:8b7b:ba77 with SMTP id adf61e73a8af0-41561939f88mr14790534637.21.1796749054581;
        Tue, 08 Dec 2026 08:57:34 -0800 (PST)
Received: from evangelion-g ([2a09:bac1:36e0:58c0::2a8:1d])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce16644060fsm1734772a12.30.2026.12.08.08.57.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:57:34 -0800 (PST)
From: Ayush Yaduvanshi <ayush37735@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Michal Pecio <michal.pecio@gmail.com>,
	Thomas Winischhofer <thomas@winischhofer.net>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+3bc656a9271e7c8a5c6b@syzkaller.appspotmail.com,
	Ayush Yaduvanshi <ayush37735@gmail.com>
Subject: [PATCH v3 1/2] USB: sisusbvga: stop initialization after first failed request
Date: Tue,  8 Dec 2026 22:25:49 +0530
Message-ID: <20261208165550.446651-2-ayush37735@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208165550.446651-1-ayush37735@gmail.com>
References: <20260907074308.109603-1-ayush37735@gmail.com>
 <20261208165550.446651-1-ayush37735@gmail.com>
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

Stop sisusb_do_init_gfxdevice() immediately after the first failed USB
bridge packet or PCI configuration access. Continuing initialization after
a failed request causes additional synchronous transfers and retries
against an unresponsive device.

Reported-by: syzbot+3bc656a9271e7c8a5c6b@syzkaller.appspotmail.com
Link: https://syzkaller.appspot.com/bug?extid=3bc656a9271e7c8a5c6b
Tested-by: syzbot+3bc656a9271e7c8a5c6b@syzkaller.appspotmail.com
Signed-off-by: Ayush Yaduvanshi <ayush37735@gmail.com>
---
 drivers/usb/misc/sisusbvga/sisusbvga.c | 104 ++++++++++++++++++-------
 1 file changed, 76 insertions(+), 28 deletions(-)

diff --git a/drivers/usb/misc/sisusbvga/sisusbvga.c b/drivers/usb/misc/sisusbvga/sisusbvga.c
index 3e75a7c24828..9e9443b52c27 100644
--- a/drivers/usb/misc/sisusbvga/sisusbvga.c
+++ b/drivers/usb/misc/sisusbvga/sisusbvga.c
@@ -2075,66 +2075,114 @@ static int sisusb_do_init_gfxdevice(struct sisusb_usb_data *sisusb)
 	packet.address = 0x00000324;
 	packet.data    = 0x00000004;
 	ret = sisusb_send_bridge_packet(sisusb, 10, &packet, 0);
+	if (ret)
+		return ret;
 
 	packet.header  = 0x001f;
 	packet.address = 0x00000364;
 	packet.data    = 0x00000004;
-	ret |= sisusb_send_bridge_packet(sisusb, 10, &packet, 0);
+	ret = sisusb_send_bridge_packet(sisusb, 10, &packet, 0);
+	if (ret)
+		return ret;
 
 	packet.header  = 0x001f;
 	packet.address = 0x00000384;
 	packet.data    = 0x00000004;
-	ret |= sisusb_send_bridge_packet(sisusb, 10, &packet, 0);
+	ret = sisusb_send_bridge_packet(sisusb, 10, &packet, 0);
+	if (ret)
+		return ret;
 
 	packet.header  = 0x001f;
 	packet.address = 0x00000100;
 	packet.data    = 0x00000700;
-	ret |= sisusb_send_bridge_packet(sisusb, 10, &packet, 0);
+	ret = sisusb_send_bridge_packet(sisusb, 10, &packet, 0);
+	if (ret)
+		return ret;
 
 	packet.header  = 0x000f;
 	packet.address = 0x00000004;
-	ret |= sisusb_send_bridge_packet(sisusb, 6, &packet, 0);
+	ret = sisusb_send_bridge_packet(sisusb, 6, &packet, 0);
+	if (ret)
+		return ret;
+
 	packet.data |= 0x17;
-	ret |= sisusb_send_bridge_packet(sisusb, 10, &packet, 0);
+	ret = sisusb_send_bridge_packet(sisusb, 10, &packet, 0);
+	if (ret)
+		return ret;
 
 	/* Init BAR 0 (VRAM) */
-	ret |= sisusb_read_pci_config(sisusb, 0x10, &tmp32);
-	ret |= sisusb_write_pci_config(sisusb, 0x10, 0xfffffff0);
-	ret |= sisusb_read_pci_config(sisusb, 0x10, &tmp32);
+	ret = sisusb_read_pci_config(sisusb, 0x10, &tmp32);
+	if (ret)
+		return ret;
+
+	ret = sisusb_write_pci_config(sisusb, 0x10, 0xfffffff0);
+	if (ret)
+		return ret;
+
+	ret = sisusb_read_pci_config(sisusb, 0x10, &tmp32);
+	if (ret)
+		return ret;
+
 	tmp32 &= 0x0f;
 	tmp32 |= SISUSB_PCI_MEMBASE;
-	ret |= sisusb_write_pci_config(sisusb, 0x10, tmp32);
+	ret = sisusb_write_pci_config(sisusb, 0x10, tmp32);
+	if (ret)
+		return ret;
 
 	/* Init BAR 1 (MMIO) */
-	ret |= sisusb_read_pci_config(sisusb, 0x14, &tmp32);
-	ret |= sisusb_write_pci_config(sisusb, 0x14, 0xfffffff0);
-	ret |= sisusb_read_pci_config(sisusb, 0x14, &tmp32);
+	ret = sisusb_read_pci_config(sisusb, 0x14, &tmp32);
+	if (ret)
+		return ret;
+
+	ret = sisusb_write_pci_config(sisusb, 0x14, 0xfffffff0);
+	if (ret)
+		return ret;
+
+	ret = sisusb_read_pci_config(sisusb, 0x14, &tmp32);
+	if (ret)
+		return ret;
+
 	tmp32 &= 0x0f;
 	tmp32 |= SISUSB_PCI_MMIOBASE;
-	ret |= sisusb_write_pci_config(sisusb, 0x14, tmp32);
+	ret = sisusb_write_pci_config(sisusb, 0x14, tmp32);
+	if (ret)
+		return ret;
 
 	/* Init BAR 2 (i/o ports) */
-	ret |= sisusb_read_pci_config(sisusb, 0x18, &tmp32);
-	ret |= sisusb_write_pci_config(sisusb, 0x18, 0xfffffff0);
-	ret |= sisusb_read_pci_config(sisusb, 0x18, &tmp32);
+	ret = sisusb_read_pci_config(sisusb, 0x18, &tmp32);
+	if (ret)
+		return ret;
+
+	ret = sisusb_write_pci_config(sisusb, 0x18, 0xfffffff0);
+	if (ret)
+		return ret;
+
+	ret = sisusb_read_pci_config(sisusb, 0x18, &tmp32);
+	if (ret)
+		return ret;
+
 	tmp32 &= 0x0f;
 	tmp32 |= SISUSB_PCI_IOPORTBASE;
-	ret |= sisusb_write_pci_config(sisusb, 0x18, tmp32);
+	ret = sisusb_write_pci_config(sisusb, 0x18, tmp32);
+	if (ret)
+		return ret;
 
 	/* Enable memory and i/o access */
-	ret |= sisusb_read_pci_config(sisusb, 0x04, &tmp32);
+	ret = sisusb_read_pci_config(sisusb, 0x04, &tmp32);
+	if (ret)
+		return ret;
+
 	tmp32 |= 0x3;
-	ret |= sisusb_write_pci_config(sisusb, 0x04, tmp32);
-
-	if (ret == 0) {
-		/* Some further magic */
-		packet.header  = 0x001f;
-		packet.address = 0x00000050;
-		packet.data    = 0x000000ff;
-		ret |= sisusb_send_bridge_packet(sisusb, 10, &packet, 0);
-	}
+	ret = sisusb_write_pci_config(sisusb, 0x04, tmp32);
+	if (ret)
+		return ret;
 
-	return ret;
+	/* Some further magic */
+	packet.header  = 0x001f;
+	packet.address = 0x00000050;
+	packet.data    = 0x000000ff;
+
+	return sisusb_send_bridge_packet(sisusb, 10, &packet, 0);
 }
 
 /* Initialize the graphics device (return 0 on success)
-- 
2.53.0

