Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525272;
	b=Px2XORd9RWEssFA6JjGjGhrCBPGsBfku/5F30cglZRVNBzwpt+h2OW4rHmffp+ka4Nx5
	 ucyrMLI4PmPvqSs8u9TsxQnyksKECRDABJV4TEOIZIDW20OjaJh9XxOPCVU6a+Du0lv8s
	 31ZxyuDmReAG8Ulgk9/j1KSoIok5wcvYMe/Y5+2hy5ryOW49yWNtnFTbrMnQ6HWa75hye
	 np0ROdHl7X4o6+g9/sCcC79SLCD1MMBc8vLB7cdx7XCMLYumo6LDClYVP8ssAwTf5Hp1w
	 g8aFORiZXTHB864TMj2ccXyYpaYTCFx2/ZT7Un4MRfPFfAobSyspC2uMuEcb5PMlgXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=JD2qFKZJmVjq8nkwL2f/bccPwsBewTpjuLJU6HoXXDg=;
	b=YH4qeb6rMCimtd9aM0ri3EWPFADE3Cod/HhOVwIPeNePHeJ/LBYETo5coB2Mg6uzGiJZ
	 9AZt8s7ueY4SL2riXmKWHLGPbaVDgD0t0/TdbeRPwxyH5wiJyv3kerqQyHqPNKVoVNMPP
	 qcN5cbB6gSrm66AXgQtirOYEtfu75uPZ8duz02RtwnQ2QJ1PVu0HbJOGqRgbSNi4REFMv
	 AcSkZH47eoyhZRNQ+i4di0D/RA99aVY4PhgFiodHt15ekgQuFbEkhZU4H0b8s5dl0m2No
	 D17izZKWiP4i1rmUYuRwEfrC44z/l+YfXDXdDBUSTDVqmaFYQRdMYMp2C8WLhvvxxOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PitXFdy/";
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16A0E606A323
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 16:34:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16A0E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PitXFdy/
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8dfe501002eso638968b3a.0
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 08:34:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797525271; x=1798130071; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JD2qFKZJmVjq8nkwL2f/bccPwsBewTpjuLJU6HoXXDg=;
        b=PitXFdy/q0Rds6XjCgb2HWjsoQkWVVdwELZUOANhJZyAH25R96PH4F0L4Ohcx+m2FH
         qUWz1okKhNhugUxhiUZq2fEt26ygsTLvVO242i4jHsEAxKjGaxbRLCf1+Rw6K+JlvDnB
         fTULpH78eL9Sc9PBK5j1J1RFtYRXKaUALgCL+ao49xqWyuOh7pnnTbJxMRBkYZUFBU77
         6nyxSdI6ZY2yc69DYRlbzcv2oW6kQoc2yA8F/QSkzxQitdt8Kp56pEoHCpiAnh8PoYkp
         VysyqYaYTC+cj7uru6TFUqlbxBo8GXRgXskk7sWGDlYk6l7ZbRSMFeIgs6jtVFHMOSkf
         j4Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797525271; x=1798130071;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JD2qFKZJmVjq8nkwL2f/bccPwsBewTpjuLJU6HoXXDg=;
        b=rF78kDMiPh5MKpF25p6wqHB6yUT7tR0FYDdyP67nzdVlCUlGGQumqUbNxewXvfWe2Y
         Osko7DUbLBPBjYTOi+DDAMSpt4KpVHvzWF4phUjevnRmx8lXTYeF49e5oPYWQYwveG+j
         BUO9tVwDUle52gYQCe6DZNkaCFBgiQKgTmodKJrl1wdtfPmJf/ViZ2sK//8+E28VGgK5
         3PnrE9gpZSX+JqzmEZ1ohPYswKLMoKa/1VS+MHiNKAwnqI3Zmr0uNoRR6mKtYYmIaiKb
         Qe6YVkWXsnd434VNAyizZhhhlmF0m3XIv1XzcBmXF3fBJQqK3WJ6VJ3KeLEewJaeR2ZF
         4xJQ==
X-Gm-Message-State: AB4q+uEtbP3DldyHzrkaE9qZhHn2yASaGrJd8zm0bm1fP1ed0sef4tlc
	+P3ibTQeJcIkLHLW0lIW0vV9GbljxB/tNzwk3J/4C1SxfVCaYHYXZj6C
X-Gm-Gg: AZFdTZd3fll9cbmXWgK+xB3ZnPMdLmo5G4ZQtmRfI9zk0o9C47IJfK7maY5Y1Na4ZVD
	3wAE5lWggH6SWFs2fMbJI6nPjbd2XnkKiIrH9GykfbDTrJLtqVukTfvfU2ToaaEuHrU2A5zXSdb
	922TpxtHsPF0MbNIay+lWuAiowSc9Cqe+YoutkeHRCT9jVZgQeuCFcLgN2R+JuatBXxSrdSTn3u
	LENPzoEH3g5wjzQh/nfsbQThKGFgC+CblId5gSf4OkztiGas9+WC97ewOD1tOn8PoP9Y8RCeGQF
	1gRcK2W8pEdP53IWVXCPNxYtUk4ejiBiXH0djoevWFjQrxx2U7S2iGEGNZbdOCFQ6aiVoVtCb/t
	38nPsYk+w0RDSov2pqG9vyunKV2P+E8zj+kFlIleasvk0X8+ru8kFkXQeY+AoVPIfgg+aBb/fT+
	n2CiWutu03YJIxJSiGEgzfc2w/dppXdcFtwz7hZUj5e92UjBsmoHquob5okThq8WykH7KT3YOvY
	UC4ZDP83LvlMmbA8kE7if375KyBPyXU4gz7VW/ReOncqUviJypn63ZQ07IQfgsq0zDj2Vw6DkSo
	c/PDl7ud8c2j/aq19MoqZjis1+rlbu7ekXdsOe2iERouHd/AsVSqnAo0gaFqsA==
X-Received: by 2002:a05:6a00:400c:b0:8e1:6df7:662 with SMTP id d2e1a72fcca58-8f211327a0fmr2083698b3a.11.1797525271305;
        Thu, 17 Dec 2026 08:34:31 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1aede0sm8853402b3a.35.2026.12.17.08.34.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:34:30 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	stable@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: [PATCH v2] usb: misc: cytherm: zero the buffers for device replies
Date: Thu, 17 Dec 2026 16:34:03 +0000
Message-ID: <20261217163403.320844-1-vineet789thakran@gmail.com>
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

The temp, button, port0 and port1 sysfs attributes read a byte from the
device with a vendor control request into an 8-byte kmalloc() buffer and
print buffer[1], even if the request failed or the device sent a reply
shorter than two bytes. The value printed to user space is then
uninitialized heap memory.

Allocate the buffers with kzalloc() instead.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Tested in QEMU (arm64) with dummy_hcd and a raw-gadget device
    emulating 04b4:0002. With zero-length replies, temp/button/port0/port1
    print heap garbage before this patch and 0 with it. With 2-byte and
    8-byte replies, the values read are the same before and after.
    
    v2: only zero the buffers instead of checking the reply length (Greg).
    v1: https://lore.kernel.org/r/20261213105451.241517-1-vineet789thakran@gmail.com

 drivers/usb/misc/cytherm.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/misc/cytherm.c b/drivers/usb/misc/cytherm.c
index b183df9826bc6..a6137898608e0 100644
--- a/drivers/usb/misc/cytherm.c
+++ b/drivers/usb/misc/cytherm.c
@@ -124,7 +124,7 @@ static ssize_t temp_show(struct device *dev, struct device_attribute *attr, char
 
 	int temp, sign;
    
-	buffer = kmalloc(8, GFP_KERNEL);
+	buffer = kzalloc(8, GFP_KERNEL);
 	if (!buffer)
 		return 0;
 
@@ -159,7 +159,7 @@ static ssize_t button_show(struct device *dev, struct device_attribute *attr, ch
 	int retval;
 	unsigned char *buffer;
 
-	buffer = kmalloc(8, GFP_KERNEL);
+	buffer = kzalloc(8, GFP_KERNEL);
 	if (!buffer)
 		return 0;
 
@@ -188,7 +188,7 @@ static ssize_t port0_show(struct device *dev, struct device_attribute *attr, cha
 	int retval;
 	unsigned char *buffer;
 
-	buffer = kmalloc(8, GFP_KERNEL);
+	buffer = kzalloc(8, GFP_KERNEL);
 	if (!buffer)
 		return 0;
 
@@ -243,7 +243,7 @@ static ssize_t port1_show(struct device *dev, struct device_attribute *attr, cha
 	int retval;
 	unsigned char *buffer;
 
-	buffer = kmalloc(8, GFP_KERNEL);
+	buffer = kzalloc(8, GFP_KERNEL);
 	if (!buffer)
 		return 0;
 

base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.43.0

