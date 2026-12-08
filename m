Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758592;
	b=Ca0ajbWvYDD/jBlciAbVrbM6McH2rjgH+1Hl4x1tLxE4kOmmcWDELYL7ez9C+DwSZ9J3
	 GHpVeDHFBy69MyWNJjnK/bMcL176JKA5aCH57nk5TM2rMiKe9+oz6RzybfQXYiBkiTe9p
	 7+7cCYWdRmbuXNoPp+s4u2k/Y+b4gXxfnXf3QlFCHfKxzRJ82hVoUt1h/IReEmquNdmyQ
	 0FpdwpRtyVDZYs15KBAMpeHxFonJ+4tqEy7U0rYi+yM0VdO13ico0Koqf3KVe/HSeRFfC
	 QWZbxWRbmjvcYMSfN0snMAFQTnuoxUq8ATLpK+nU6rUwS/FaWB7Vj4zLLXyolJq2prg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vBN8iuddt+4ZhqdDPgoY3OQ1uvfS4G9KU9qCaUPKLcM=;
	b=AMkX4d/UN9A+63EtNb4lBqJjksocPii0MtAq2L7L3U+vm18uvrFdwtk2ZDCVD9caJK8W
	 SudMG/c1Frum5t1gaLu27DSHP8hYyZaucTHH749k7dI5W41lzBlDRHEa5BTF1hBKcLrJF
	 g3bszf6LI3wqMeBIEU12Efqvs8KE3qvzxLoeIWq5pllCN40u7pvt2GrgZGRrc0VvXaKlR
	 o96AkeU/pTINnamSZsyxvwJ1AOGDMcEt626jzeozsKrL0sSLKq9JB1ORhNJ2hPjbhM3ZM
	 QnnXhPVVCGmJbjBN72g9YhNjeuUrYU0JRZgLrOctbSGpW8ks1O9Hwi57i72gQGWUdqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c4rintPo;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2F78606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 19:36:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2F78606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c4rintPo
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d60183f9so161803c88.1
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 11:36:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796758591; x=1797363391; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vBN8iuddt+4ZhqdDPgoY3OQ1uvfS4G9KU9qCaUPKLcM=;
        b=c4rintPo+Ag7KxNOEyMdVxSQ1gfyoDvdsOP0/S0Q4a6lUMMynjyZrWERgHyHeXUj3g
         XlPsXp6MwlL/uRWE7pAmaVHOYUm7233/xfYtoWA0/JF5rbAbwNojYXy77+xtATGwt3wZ
         xQ1gpqlRQWWIRg88yfHS1j72xTP9ilvyJ/fZGZQYubHWj+pGvQCIzXUUSjYW0cl6ile5
         fDQ2YejUMszknOZQfXlX/jwbY4bi4LpGKKqUTxnVUHACbvVzUZKhP+gWckGyF0RMaxf3
         29I5LnQd3JFz8pQjznqJtYq5zO6Xpw4l3zA8M+CVGzSDt48qivR9a+IHjDg2I8ftXyp0
         ftkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758591; x=1797363391;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vBN8iuddt+4ZhqdDPgoY3OQ1uvfS4G9KU9qCaUPKLcM=;
        b=2VUp9XDDtjRoHb6Sy2pyTN7793K+g9FhpOxGIYkNf+omJCgySYLB+j6WdKT4ToIVd8
         +OBhAZpnnPLkAES52lAlhgFxqBhda5wwS4+BBzrAz4CyF7lj6DM0fJG9nQpUy3fc7QoD
         NaSR2mdNokXYWCm+cGmUIcF03r8bsR+RpydqadCO9xxZJ/HVrJjVUlbDPHp+SfYQOoIv
         Sy977O0ADiAdh7wmxIy9bAhUH2h8E843ATMrHQ3zkR5WoQF3NHKLsxQyRTZa4M2fp3Nt
         E9ns4GseOZ5x/bGHwWYGRQ9tCJka/sL6K6S3ACL0bVEh/WdvoIO5/lGEjCGdeMY6MSEw
         L4og==
X-Forwarded-Encrypted: i=1; AL+hErGxIkCW6RgHW/NR1sxFxYUYrSoWj2yx5O/O0m3E3bOp529mW+B+MpBtbvRGaW9+xqbGbA7Vxj3C2os=@vger.kernel.org
X-Gm-Message-State: APuU4Z+knrjnLspQxBbsz00BVLk1ys8ZrfCr9lskmMZUU8DAR0NfCtRq
	O8Bn5cddQPe7x4no8feSNNxWPVBBeyD51y7fHneLYGzIVwVWvXPkPa/D
X-Gm-Gg: AZFdTZfAkzGbIaA6jYNNzIBnZfF+Zvl8beecyc3TsHIqQCCIIEbFH4OV+vPm9v544YX
	8znFpKlWS9ZA/nusm+ItZ8JTtFA++gYxzXa9Dkq8xR7yqf3MLkIeTCMkvdBuhXb+jOgoC2ikoOj
	dAlsQc18mLtJg8vGAgQJGQ83ORYyoxJaLz+SsG5KTLGlFDRwr6/iRdMDfQ+okUy/sqLaCr2xvkV
	xhpJFwN0uBCMGBlOuLS9Og2QBSTYg7iFnJS9oXOtJCOoyeEd/WpEar6wBHhTp6yC3BLmbIF+Syo
	8PsDc4fAVtkUJIFLO9cZ0uFo5N5ZASb73Ib+touOwbzgoFuJEyExl0kLKT0uSy/Rb04L118CFC/
	S4HdRkdnvZFNGrh2BywaPF0AgzRCkT4kQ4aVeD/nmWiGAKhfdxOgSqaa+FPkdArPXyQZT7juRh8
	5ILYHZJFuBpiJTBmYvi1dMH1S2UF8qfkCR7ROOzm3aPtS43DxcLjBFl2tGkjPIlryWGENrn1jty
	Jgbg84D28h6M8rljIyupIbFXW7LoMIZ64tiLp14lq377sxJ3Mf68/3cxmpYyrx1xGnZcaeNJBiU
	YqVnIdye1m5flJG1BZs=
X-Received: by 2002:a05:7022:b15b:10b0:1b5:514:6a23 with SMTP id a92af1059eb24-1b5fe87ae66mr148845c88.13.1796758590948;
        Tue, 08 Dec 2026 11:36:30 -0800 (PST)
Received: from evangelion-g ([2a09:bac1:36e0:58c0::2a8:1d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6ad149sm493953c88.14.2026.12.08.11.36.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:36:30 -0800 (PST)
From: Ayush Yaduvanshi <ayush37735@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Michal Pecio <michal.pecio@gmail.com>,
	Thomas Winischhofer <thomas@winischhofer.net>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+3bc656a9271e7c8a5c6b@syzkaller.appspotmail.com,
	Ayush Yaduvanshi <ayush37735@gmail.com>
Subject: [PATCH v4 1/2] USB: sisusbvga: stop initialization after first failed request
Date: Wed,  9 Dec 2026 01:05:48 +0530
Message-ID: <20261208193549.463204-2-ayush37735@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208193549.463204-1-ayush37735@gmail.com>
References: <20261208165550.446651-1-ayush37735@gmail.com>
 <20261208193549.463204-1-ayush37735@gmail.com>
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

