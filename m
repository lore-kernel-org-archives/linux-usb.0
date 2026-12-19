Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797690689;
	b=yadOleogFstIeI6QFKuMi28txY5ZFjs0skobSaPhFnFn+hk97unXOtCxaO0AeAlFQ5pw
	 U/Jlt2wOKi9Az5EZnf1x1dFvpuA297jRP5nI2Yybf+iXC4Z38rtiwFeLZhjtvIjclv9IP
	 u/lXpe2TA3xGjlaq/tsmoC0Nk+zbF2txQVCrsgIwjrUF/SCkx3kyZCvayy/KC98RW4XDP
	 vb48cvYJda2ED9Dk1Nf84TVTtEDuAKXuHpVPIwO977ePdATbO+p7zDgQafqaJ2M3K94PZ
	 WX/Tddo37cIyqFOowZDvs/Q+RD5qXCyhXJ1JGPt+XVYOxQrAFhIHZPWMvgdhJtmA9Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797690689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=VIgBmVSYsi1IC98ZaPDeJEcitJzEfWbfDAyQ94hhgZw=;
	b=HkO4JYKmrLhUCB4Rw9ODqf/5RdyEJnIzljkw/Zj7pnKOLfcJ8fZQLASR/HZoSJvzupOZ
	 3mVyvw2mcTAvhQiB54xdyM1aK7WiFaqWa74M+5GPUhy+y9AGhnIcz796vLgMNLiyfyxi6
	 dREVx54oRsCdjrEtHgHJwfXSRqsZJJMDfQiNEU/wL7IrUYUB/x/iDxgtoF7soUx+mgtjB
	 4tl38TRG6qdCoacbp1dWC9tdV/532b3B282SReJ+4haLi+pmO2TF64x8qHbAmABXESE7R
	 /6OlBeuPN0iu3Xy9SV4AMent31ZIpc9uG2NYjYtCN9lWL4KQI4Wvm7EnI9RXKd7Im/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KRZd3AV2;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1279606A32F
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 14:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1279606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KRZd3AV2
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38aa3c6e5fcso249479eec.1
        for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 06:31:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797690688; x=1798295488; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VIgBmVSYsi1IC98ZaPDeJEcitJzEfWbfDAyQ94hhgZw=;
        b=KRZd3AV2ItxyY0sNS+k6vDNhQzS/+BUA7vHl7l6JVPb5mVQLMtBlXA+GgGqfcwc2Bi
         tkCrLvi/n5KU2QKYS6XG2luyRlSq8cp7owEt5OY9xbHfYzddQY2Zx6H43Pva5KebUe6h
         /3l9qCRUn4nvkkbjCAgVoroEGvasv9yCv0tETsLCcvRCkV5CbQ+C+34nLXIMsveg2G6u
         K8BRRuwjARwyeNxyiFGFg0Zm4CPhLMQ9MkF/PKt1WJWqjVtyDbbV6HTYVTPDiME/43gz
         ubOacTygnFTPiX00AAq215DPoKw4Uf3EscvlmXNukNI8Zfb1BGTumkbFZqNL4SCnChOe
         L2pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797690688; x=1798295488;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VIgBmVSYsi1IC98ZaPDeJEcitJzEfWbfDAyQ94hhgZw=;
        b=qnbmVZImgO7G2IpBbixn8cuCi7h1GZj83CralIKorHdyF/P6XkIe8ZJFn91XYq1gBe
         qmMxAtkbziq9cXIUlIhU3zRrahH5gNcwJbEQa4RC98M1xpWxutI5TvkrW+etVPsBNw0E
         gb77zoVMIeAV3KBjjDiT7yTy+5OeaLgZydD1KTGDbgx02u0fcpiSY6Htvzw3zI3C3BjR
         Jyp8Pg5JegzCo2leHqYf4Kl8KAqbfO9wtGxhANk6GudG60NiFKn7f2yV5OcKB0lCnvmm
         nkR1WWyxjXdmqTLuKcu5X0mt+2SS0lbK1nuHA7Ql3YRvyEH+LhBfEaSPFaUxPU3WRljn
         gWSw==
X-Gm-Message-State: AB4q+uHnspjTEroe8RhGiV/hNh9Q2aBI0PnhElGDYJ9QquiTR/0rAkZM
	mMtAgG0sWZACqHCxlBnGdobCd8egh/Vq7ZMal7KPCpsguLZWa2SYISq7
X-Gm-Gg: AZFdTZeD+xZGZOTwRsNT9AHa9zSvbZKduNjipZboyj6WsLwQFjKPLLDEV9hOMqUTr+5
	65Co/gLVmQzEH7a0R5S6G4cRAKYBhTRy4cvF1epuuPNot0K943epCzdDFyRJfDwzeYPnBWlusmZ
	3KmRwxuK5cg6sf7dlc+GbRnEzkHijuALIrhK8Bq4Z7IWAyzN24LVMwRmYKXpeAUDnrbKkkBtYU+
	fLuNki4dD3IicOgnSN5jp4XPJ7PyBQvGwL9IqC8Fz5bmHbUI4DU3NksB8+MrHIyli+qPV/OyPbK
	2f+1rP4Gsl6x0t5Vo1vIQNpA8P1aVPgjGPQ9PhXOlb2Ckv9JeyKbfPlEOaMBKoHngIF9royZs05
	zeKwN/ralgGPYtqwcYr/ZCaV36xj+/I4mcHc5OzYbLhLMYoKXOphzziot0orNC5v+o77hQmKDDu
	Tp9MrXLMPxR6+NO5t64fYxy9acTuiDZ9pjyR/jfLk/jNRzv8iAZIm/aPUzQc1DTZw6L2Vqnb0oy
	gd4XF2qdMxGR6xFw2dbh2TRk8WUGm8BH/trMuQV5h9js4R6XZwNlISyBXlFdxlivQVdbd21MLqD
	WZF6HGxXlLtD/62RYSGLAM1EURFAyAIcbyttPQWNiqw=
X-Received: by 2002:a05:7300:8b2b:b0:386:1e2e:ce0a with SMTP id 5a478bee46e88-38a9a55758cmr2785815eec.27.1797690687811;
        Sat, 19 Dec 2026 06:31:27 -0800 (PST)
Received: from toolbx ([2404:c0:ba03:be99:946a:86f9:457e:34c9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm6690393eec.19.2026.12.19.06.31.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 06:31:27 -0800 (PST)
From: Hafidh Musyafa <j5musyaf@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>
Cc: linux-usb@vger.kernel.org,
	usb-storage@lists.one-eyed-alien.net,
	Hafidh Musyafa <j5musyaf@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] usb: storage: Ignore UAS for Initio INIC-3639 (13fd:3961)
Date: Sat, 19 Dec 2026 21:30:46 +0700
Message-ID: <20261219143046.8405-1-j5musyaf@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The Initio INIC-3639 USB 3.0 to SATA bridge (13fd:3961, bcdDevice 2.00)
does not work reliably with the uas driver when used with an ADATA
SU900 SSD (SM2258 controller). Commands time out and the host is reset;
during early boot the partitions cannot be read and the root filesystem
is not found:

  sd 0:0:0:0: [sda] tag#13 uas_eh_abort_handler 0 uas-tag 1 inflight: CMD IN
  scsi host0: uas_eh_host_reset_handler start
  usb 2-1: reset SuperSpeed USB device number 2 using xhci_hcd
  scsi host0: uas_eh_host_reset_handler success

Booting with usb-storage.quirks=13fd:3961:t (US_FL_NO_ATA_1X) alone is
not enough, the same aborts and resets still occur. With
usb-storage.quirks=13fd:3961:u the device binds to usb-storage and works
without errors. A different SSD (PNY) worked in the same enclosure, so
the failure may depend on the attached drive.

Add an unusual_uas entry with US_FL_IGNORE_UAS for this bridge.

Cc: stable@vger.kernel.org
Signed-off-by: Hafidh Musyafa <j5musyaf@gmail.com>
---
 drivers/usb/storage/unusual_uas.h | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/usb/storage/unusual_uas.h b/drivers/usb/storage/unusual_uas.h
index d6f86d5db..4f02bc63c 100644
--- a/drivers/usb/storage/unusual_uas.h
+++ b/drivers/usb/storage/unusual_uas.h
@@ -104,6 +104,13 @@ UNUSUAL_DEV(0x13fd, 0x3940, 0x0000, 0x0309,
 		USB_SC_DEVICE, USB_PR_DEVICE, NULL,
 		US_FL_NO_ATA_1X | US_FL_IGNORE_RESIDUE),
 
+/* Reported-by: Hafidh Musyafa <j5musyaf@gmail.com> */
+UNUSUAL_DEV(0x13fd, 0x3961, 0x0000, 0x9999,
+		"Initio Corporation",
+		"INIC-3639",
+		USB_SC_DEVICE, USB_PR_DEVICE, NULL,
+		US_FL_IGNORE_UAS),
+
 /* Reported-by: Tom Arild Naess <tanaess@gmail.com> */
 UNUSUAL_DEV(0x152d, 0x0539, 0x0000, 0x9999,
 		"JMicron",
-- 
2.56.1

