Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563905;
	b=xgbQR0cLHPLScjH4CmxIng8pnefAy8rrJcdbwLGTMSI3sTTgG6O18v5caTQrmEdKNVCN
	 qaxiiiU4mZBbnEdXLE0MKh2ZdpAtOcvhhLxrfKKHmWju3NTARi9DIB1i7rmgvKZERTeAV
	 Q5e6H1u0fNaQ2+USJXCgEL3OSgFhgEkfZFCfmZSaA8MByngu9y2aQ0EgnlhF4cF/BHhcX
	 1AhVgwRqkOiDqXfAl73ZcgKjs/uPQ/UvC5L/tgQBv/cS6ygD+CSQEU+yA4roE3kEAEiZh
	 rw20EJOwpamMG3Im+WP0slu4h5wJgP08EEftFW8dv4mdyvL/4cdRz95h+rtotzTAuGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+ObSyPndw8tNSh6IYsmBnVee12ipLWdn9k+6DLy6abw=;
	b=D8ZX7ctAlUcdlsbBC/369WaJ9n37v1Cq4K1zN/19kluLRT1PM/BwBclm5+h44D6MvSD4
	 1Z1jEmnGDU1imtk66dt7qAGsUdaxWzE5EQJVdCN6C+thER16vWaLDVWLcxACvfAnNOJEb
	 jSZB/Rv/x7Vs2SNzwQ1HmBSMiMIxKQWs4wAAuixxR31i36T8pnxgdihI63Od5Rg50RIee
	 wjtCpy0C13dJvvwbdt5CypQ73MsbFp8t87UNcsZAtvRt2wsGPFGRGfZvf8QQLBmDNGojm
	 4DgpVq7qOAL+Ijel5tsIsdh6D/6X4aZxxuRFz2Wz97Jm5W0VeMS6d679yJDg2M5K/mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M+aiXPvh;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44205606A335
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 17:05:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44205606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M+aiXPvh
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b546061d58so287460c88.1
        for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 09:05:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798563904; x=1799168704; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+ObSyPndw8tNSh6IYsmBnVee12ipLWdn9k+6DLy6abw=;
        b=M+aiXPvhN0zWK0ljvv1zYrjgeQSOUqejmkeUNov0AJdGQkZQVbG9WCopS3IAPbcWj0
         VGKXJGu7g76U86DcdhJb+51062mw7T47xt9JcuQ6UkBB6qYNqyT71jkJzr+4K+r2Gi7H
         JH9TirxXjV5brqa2AOIcPFuSpP3tWbcDwPCa6TAhvs8KZzRNvuH7yYYyLzDpI7QHc6k3
         j75stgnKeODng0W61WNkaTA9AjA4SlGqLylCsKlR+MVB0Utyvqu4/x/KLN8U0Kx5JU/p
         enFySaXgOEXg3QfQYX9rRGeiXRxdxm4VXPyMbWNgljgedAsxBw6ZWHubiZvUgpMMr9/T
         uG4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798563904; x=1799168704;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+ObSyPndw8tNSh6IYsmBnVee12ipLWdn9k+6DLy6abw=;
        b=au3abox1Yaw070r57tBTKQG/fztrZZYm7raIKKXHUDMKNKu45KncAM/qY0pH9Ee+zI
         pQq4iD2Dw7CIRUijKtmJez/11CffBnKpP+G4DhH0w/0+ftpiVY+mJ7tjaVS7gRQ5wM45
         HkR1n6frQySr9twcA9E3cJX4eICP0b+SnBnTuriKlvAGkmH74lAeNZjasQRMT4KTpdgj
         7tqQEiXaT4KJKSsbUhfKgLdZ4AGiC4EwRwvkYfPHqrEXejOQ5OGiWjRN+1mMOrrAZ9W5
         nBXNIBi2yzlk7NbtDs9Ke80yZ1yCt4tbVfWB8s2UFxYRUPzHswm1P+l2YaR3Y+B6dByJ
         WUsg==
X-Gm-Message-State: AB4q+uEH5cf6ZcMuPyluDMkHm20d4HNooAw6j4LoUcX7iSfrHttPjuaY
	a3qEM7uSKLvlMXXxOCNbIwzEYbg01xja1+3QsikRca6jXpYSG6erOrcMc0tVEQZ7HZY=
X-Gm-Gg: AZFdTZcUVGPa9+MPXlHgwJnoI1CUT9afASaFftl/Zr2ETlhLqyCxX6t3l/tNB8YG/Lp
	0hCwOha7saIWpES2Nr6U1Yr6e4u46wIopnR2qmRw5BgLZwZNAnfEDh2A+nBiNYnGdBnnIqIfqSf
	tWDczW6WmFoG+3em4YPjZlQBb/L127/flMStPfmbsM2E2OcwGPYzG8z4GO5E7tjijHH3DfvUmgM
	YL/VavqaPYxebuh6AFoWz8UpszlaYO887q5vdu4yku8p/8DXIPqSsURc+HTydKVADbmGnXMygup
	R0ItZ+Ale6xItUfj6XYRjNve19PfD1TYxm0ybWXX9zn3a3Y+QiukwNO0Q4Gk2aAdDiHwYC6bwPD
	QnRgO5ZelwtAq4evPaE/vuMvx3DsE/LzqoG4Z4DGD5fXf0Uc1W7HwSGrs+AK/4PZTdSBzi6QQ1l
	xgt4ZKaK/yE9ZW40W1oC7nHMkHZTIX+CNEyvidRRbyp3Kn5V846L0Jr1Sf2rB1tXPns/srzx6Ck
	5c3bBoFM6Q2w4M0LkiK8jbcFydogIg+DpE1julMcygcjPC2/L1jz/ryICpO4yNtZhxt7wU8fjJF
	+3oWOLgsZdyfyon95NVNyFJ/P5ySnoWey+4SmFzbg/qX3+8H7SlMSQ08oAZ0EhgWpAmbEPheN3o
	vxohhodK7yxARSusboYjqAmpkTGO+jBg7e6aEIjm3aA5MnGBDKtE=
X-Received: by 2002:a05:7301:1e48:b0:389:9cff:a14 with SMTP id 5a478bee46e88-38b145b4d1bmr36708755eec.0.1798563904077;
        Tue, 29 Dec 2026 09:05:04 -0800 (PST)
Received: from tofu.lan ([2407:8700:0:53bd:c472:f81a:227:d632])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm76977172eec.3.2026.12.29.09.05.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:05:03 -0800 (PST)
From: Alan Almeida <alan241093@gmail.com>
To: Oliver Neukum <oneukum@suse.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] USB: cdc-acm: send ZLP to Uno R3 clones with a fake 16U2
Date: Tue, 29 Dec 2026 22:34:42 +0530
Message-ID: <20261229170442.621087-1-alan241093@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Some Arduino Uno R3 clones have a USB chip that is marked ATmega16U2 but
is a different part with its own firmware. It uses the VID and PID of the
genuine board (2341:0043).

Its firmware passes data from the host on only after a short packet or
after 1024 bytes. A write whose length is a multiple of 64 bytes gets
stuck until a shorter one follows.

Set SEND_ZERO_PACKET for it, so that such writes end with a zero-length
packet. Match on bcdDevice, which is 1.00 on the clone and 0.01 in the
genuine firmware.

This does not help with another bug of the chip: it stops accepting data
when a single write is longer than 1024 bytes by a full packet or more.

Tested with v7.0 on such a clone (marked MEGA16U2 2248 PH M3E28Q): 64 byte
writes to the Uno bootloader get 32 of 32 replies in three runs, and none
without this change until a shorter write follows.

Link: https://github.com/iwtga/uno-r3-fake-16u2
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Alan Almeida <alan241093@gmail.com>
---
Changes in v3:
- add a blank line after the entry
Changes in v2:
- fix the indentation
- move the entry next to the other SEND_ZERO_PACKET devices

 drivers/usb/class/cdc-acm.c | 4 ++++
 1 file changed, 4 insertions(+)

--- a/drivers/usb/class/cdc-acm.c
+++ b/drivers/usb/class/cdc-acm.c
@@ -2071,6 +2071,10 @@
 	.driver_info = IGNORE_DEVICE,
 	},
 
+	/* Arduino Uno R3 clones with a fake ATmega16U2 (genuine: bcdDevice 0.01) */
+	{ USB_DEVICE_VER(0x2341, 0x0043, 0x0100, 0x0100),
+	  .driver_info = SEND_ZERO_PACKET, },
+
 	{ USB_DEVICE(0x1bc7, 0x0021), /* Telit 3G ACM only composition */
 	.driver_info = SEND_ZERO_PACKET,
 	},
