Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112537;
	b=HUiehUmKK73+8M+BaK6dm4V74ldOU0+8qpsWQaQbGOe6UzuQFikNoOUU59EUctH+GDYC
	 Ep5XbAx1gsr6Hii0rqz0b6FmcgpWIzYh7CJQrJc6Jbmqxy0b2FDQK5rYeW0U1dYhCNA1A
	 nts4ED+XVk55Wx70vVkRw7v9xaHm9ZQ0OKm/vaeBXXTVhsdIoq2czCGoJnrg1wu2acu/t
	 0PmCFpBmoxwxtUwHfR2qv1Q8RVPt69zW4Mkfvn0FiL/1wxtDz6fmO4FDPWiNVR5PrF8Q5
	 IItRztRY2Owk2mSPMhDi57KN2tQlcjhDqTrTcFm8VodAYxOT6DChp8dB5A+1JV7duTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID;
	bh=0Ub9qF/xeEObv4Bei7XBcRCseIVRz9t0MfLl5ALWKBk=;
	b=Jz5MWoDF7PwlItfCDhcjxM1S64DVKS69EQXbKmyqJEOva3kbPvI6k60XTsvLCk/aP7N6
	 uBRAKPsgBEIW3jKMiEjUg5lGu1YQtxmG6+FX29XzL73EMTJxtOsH2rsMA3iJbUt5vmkBc
	 F1236d1xCtBf/HO0BtCaET2Fa0rAE1L6cmzfhDU7ZhQCFS5hiLK/U3lnCL9Qjfke6joXQ
	 absy+18QIXqexkatQcRBTewTZbfdBeLn0h0+W9wWPMeiWxW9k/sSJk5C83HUM5dO1gnYR
	 vHhCPqtMAX9FfUylOTvbSzUE5SUXVBTA3bUU1k89T3BpUgWPnGpJcdtFCvFS2s4F+UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uOTfyqX5;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE9A8606A31F
	for <linux-usb@vger.kernel.org>; Thu, 24 Dec 2026 11:42:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE9A8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uOTfyqX5
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3bb70e0be6fso1713234a91.2
        for <linux-usb@vger.kernel.org>; Thu, 24 Dec 2026 03:42:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798112536; x=1798717336; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Ub9qF/xeEObv4Bei7XBcRCseIVRz9t0MfLl5ALWKBk=;
        b=uOTfyqX5/N9UJxVxRF012npKMt7mlwPnxCAIR3bC6Jp9+JWls/V6bmqIxuFAEOUf+5
         /5AuAuis83YXwDlx+dyT5BVgfzyACQEwCX56tFAtTmXYaMJdtyv9p8wQNP6opki62SUo
         t1OWxioe93v+PQPPaXDu4LeacoHTCY+9ubkP2KGP6gf7Bx6qYcr7mNe+VHRlmJ89kmd9
         vRW6UUvQwcgeLUn1irMK2uFXKk/H3eHXVGfjZ3x0Ll4Jmkm1VTJ9VBWS7Zn8TaqWhVIP
         CrXp81u7Fq5zW3sqJXh/gPGbXImqlsWfz3od1qU+QNKNHbcFgfy/0TBOzlKjmKzpSi0l
         SABA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798112536; x=1798717336;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Ub9qF/xeEObv4Bei7XBcRCseIVRz9t0MfLl5ALWKBk=;
        b=qRlXx6HVHQVXsDN3A9BkVZXtpt8PP17qjWbcbicYj27ivWs1XKGQaz+TF0GQXL0js8
         6TcPuCeRW6Xshdxl6Mfg/nboz0c7aX9IV1yiutdQcWxqpfw9njMoEl8oliWNv6safzyN
         E/MtcaFalJD1SXNCkmDwZVJ3lEirkpN+pPDwdPgTF2gR9Kw+y9S0JPX+xHsGMPCLEMOQ
         g8miBnqHW0RuFaSwr5lhvL4k7plZWsWwdpcbBCCWL6d4jtDLdskPjuhRLrf2qnAV70Il
         qC69wpJg6NlZCFkQmbG7Yhpyu10I+g2Lcc2nSVvKTgd03CIHeJi9Nf6fpCVE4Wrw8uPw
         CBnQ==
X-Gm-Message-State: AB4q+uH9rWt0lRY539LkBP4/VpkzILy9k27nqW8CLu8uFYntUJEFA87h
	Z0uFfIc1xKH8gRkdIEpOa686Sx2N19Z2fpC5L54fUTajVElflUQZHop/
X-Gm-Gg: AZFdTZf1JprfRDogV/F6EMbxXdoKt9CoD6Yx9ozjP7ZRr7PG93wNEgWqxBZluyjBGBq
	DNc+Yxn+t05Cmcf6pWZOrSqRgFh/g9rZzNHEZx5TzTJXPaeDuN3UfiXGBYHcLtlt9/ecStwVKfo
	bANgy5HD0tfBvBDW9/p5H7YTxf2AaqGGY4EWsxDT6u/cH9S2Xj4rOCWZ90rh2fL1lq7Wa9dSaf9
	CXf/ObHchdGeDgVB0KLmKb4eJGpwMQsJmxT1AB5nK7HDPII9ln8rhwGx2IH/pxlSyKA1M/mukrO
	t7ZS9F5aZVT7M87mweMVNf7fhjEoTL8Xa7rD/2aM2/1PwX7VnfIAszVRQpIdbveBOU2RxIPPZeg
	zymXzwOzD6sv0JIiIsf8YGFKUF3EtSrHYrR7+dFrGOQRn6NVr/cdtoQF1Hch/wH9PVcYCMo6fkd
	893bhlflEVQixsJOinNB4cMv4MIBmWwLiz/l3vi0jX2DMyMkQfbd7wlHalgtSdcKkQMvM+cBDFo
	qx652amPpJyLYN0qrlhaORKNaHIkhwy1k3xHH1k3egN51jFjsUyWiSuiqRWDQMNOEgLCOYHbg5R
	kSbmQh+ef1WF5t1Rf6H8tBV1I4QQV4y2LPgGPcqTIZ/79kBg5mbRnbLBAwJSGVj/hYlyS9tFBvH
	BbQd98+M=
X-Received: by 2002:a17:90b:3d43:b0:3b9:4bc8:b1f4 with SMTP id 98e67ed59e1d1-3bbbb6b5b5bmr8111305a91.24.1798112536038;
        Thu, 24 Dec 2026 03:42:16 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbf8da3b87sm6243998a91.6.2026.12.24.03.42.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:42:15 -0800 (PST)
Subject: [PATCH] usb: usbtest: avoid a divide by zero for isoc endpoints with
 maxp 0
From: Alex Guo <alexguo1023@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 11:42:11 +0000
Message-ID: <179811253157.3896389.18078345190041347404@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

iso_alloc_urb() computes maxp from the isochronous endpoint descriptor
and multiplies it by a packet count that is at least 1. It then divides
by it with DIV_ROUND_UP(bytes, maxp) without checking for zero. The USB
spec allows an isochronous endpoint with wMaxPacketSize 0 (the usual
zero-bandwidth altsetting 0), and the USB core only prints a notice
for it when parsing the configuration.

get_endpoints() can pick such a descriptor for dev->iso_in or
dev->iso_out, so running test 15, 16, 25 or 26 against a device like
this hits the division by zero.

Return NULL when maxp is zero. The caller already treats a NULL return
as a failed allocation. The same kind of check was added to
alloc_sglist() in commit 564e69893c63 ("USB: usbtest: prevent a divide
by zero bug").

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Similar fixes:
      564e69893c63 USB: usbtest: prevent a divide by zero bug
      8e58b7710d66 usb: isp1760: check maxpacketsize before using it
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/usb/misc/usbtest.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/usb/misc/usbtest.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/usb/misc/usbtest.c b/drivers/usb/misc/usbtest.c
index 8759df49be28..6ee8e0b76931 100644
--- a/drivers/usb/misc/usbtest.c
+++ b/drivers/usb/misc/usbtest.c
@@ -1991,6 +1991,9 @@ static struct urb *iso_alloc_urb(
 	else
 		maxp *= usb_endpoint_maxp_mult(desc);
 
+	if (!maxp)
+		return NULL;
+
 	packets = DIV_ROUND_UP(bytes, maxp);
 
 	urb = usb_alloc_urb(packets, GFP_KERNEL);
-- 
2.43.0

