Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635202;
	b=jDcTodQEKzGv7gRY41KfpRV1Tey2Vk3B+jFkSe0cUy/zpo1X6299YGDtgPZaHm/MFAxj
	 bZXF4fQDlLSUt9CsmtR6DwAklOZHMUGyi7AZqJ/9ac+4pNr7gekoABVTsltt+4B0mEZcv
	 XzDs4USnu4Vv5vUJdsx/ZyhSWdhdub3SduuMmGWPJIFqLenR5CQo5EtQbfxLAGVIApWnc
	 Tt6kLzF+ggmSRNwWghvBzTaA2Agx2btaUTGEA/rTVu+Rl0+3SQY6pPWuAlh8P4u8pRobu
	 6f8Y0s1wxSHG9IeQrwvsvzJb5R2oY7kc7PV/kxzrX+Y3dL9mY4efp+G7Qely7tqn/yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=oaE260huxRY75kbivUsXxh3RjkYQBR6nI+iFbZ7YtiU=;
	b=REOdgMbYAJ0itA6lu8NIuG04B9JyptnFJYo1Lvy4yVUXhJYLXI3oo3EumgnYNaSTKujd
	 CdIKpiyid2nMO0tg13Y0VvV0n1t8PCQEw3WgKVEb0Z4jVoGOJf57lC6GiQ+PcDMccfo8f
	 eC2ODx2xVUqI0Fgl/qq/fQtRIefjO2kYfsdJKgSiVyXMyMkelHgzCO3R058498yb8Z7Bu
	 J1vYjuQxp8EKXdq8KnB+1V2f0xh+J5AUnqSDw4gtrrNmHbpt2gB3vlM21QrAN/wZ5IiRG
	 TMx312WGbfdKoc6ksVlAbhvX71RwQBW9ULQk8/tziUTyMFYFyswmlz6y79LEigsfv6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=BuBvfmkm;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC5C8606A31F
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 12:53:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC5C8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=BuBvfmkm
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so48417405e9.3
        for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 04:53:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1798635200; x=1799240000; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oaE260huxRY75kbivUsXxh3RjkYQBR6nI+iFbZ7YtiU=;
        b=BuBvfmkmlDn76zHWVYHWqhzOFw4DY1D9ibYqUBDbGhH/XqMBmqCQi7/ALxcHu+FY/t
         unyrnUqWWG6QYvyfAxL3wBpSYCD2rWFkwSCrX7xm6AcgnS/HCcE9V8kkINfuvXhYfemq
         5/KcCf5NmgITXayzDm7evYspIuBr0gT+ec2NqwV8pteKBdU3GnS2TTe9srnR+8bW79r1
         xG1GnHWYpvfm90AEDerrWKufCNsOd4uTErlSeTWtp0BODIu/tfA3RL6LbZTh/Rwez2ho
         rpi1Kj76J8vZ4kmd1pbjQBvmsdb5MtiDo9pI8uI/JxG75Df0c010uUxA+z/kborjHDTq
         ncIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798635200; x=1799240000;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oaE260huxRY75kbivUsXxh3RjkYQBR6nI+iFbZ7YtiU=;
        b=g7uGPutrG5jfLFQgLEuKdPd167c4G+VrhO8byzK0xefUwM/HhMyod5QfGxZVjRUR68
         e00tA2tKlSX9U54ySqSeIdgh4cuK1lFFLZdpLdFfNSnNL+12mgin4wNGTFmgKMPxLFTd
         f8klZC6RtoK6wDy75BczLQSycWHbGr8JbM45nYmuF7CFmCTohCxkyT2JdFuyfuyLt1ST
         ITpEt95P9CoutYLl9nBYEz7geOi+FNMbGPyTx/TmDyrOJkZ0qe16lKavcemNoD6j5LJT
         U8fnRq11HlAk8HmegEX670K8XSADepaZENSh/vCNyLy8mj3qzm56yiLLyDuBbG8eo/ZM
         a/UA==
X-Forwarded-Encrypted: i=1; AL+hErEKXwUhblv6hPaCQeAzub3foAxQe6C2//2GwqYK/kFwbQWhgd80UIf4M2ul7RJVao47Jw5KHSrhjiY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHI1eXvdcGtuRGpadtHrH9bpJzL1dO5+if8ZrYJca9syqXTE9BE
	TAVL0nrvGb49+5eCsl41+948MkAqXIBFQfzrSYmTMUctjY1+Cd8AWFJZ2f4BoatxGS4=
X-Gm-Gg: AZFdTZeWdnQOxeaffIsomdNHthTS5Kph7Ud17Ikvl+fHxl26VNQo5PRkqx8gkJ++gvH
	/OzAuf57xI1D0FcqXEsFD+f+Z9hpzEK4TilQixWDy6Mvmh1Jw8icOsPK+UNpXSwChVYN52G5PLr
	QjInucDYj0uoYHPtpqMCUTYOGNNCj8yRp/R8+ouF3TDs9PUbTN5tzR+Sz64Uv8lN53hhXekBvqg
	tyRBzGzLPJRBmMidKI7J9mF/qKJMCnTLMbtkaxkOjB1wOxHxy1x8iX8UD+ezB5qTtDyFYZp5QcE
	XmA9oi3iOKtEhhsjsgYPc2dKnHD2W+l2M52RJmnWcH1HPM5JGSJwKbSDSaPWBegFtzVkzyCh6zE
	cosbRH2cWshd3Hd37GDDZwlfKJv8RQLq9G3qF3o+FxFk4FNhdNBp5g01NFFgUWrOEeVgJ/78Vyb
	8+XVydRm3s/rOmv8mgx2UR2gRnneKFr9PWARf5yodLWRq46gSXA40hK3ByoR7TovKiCuVvDTGo4
	cvfyrvcv06EOO2b1Pp7P/hCSC7cq/fz1wJybCBGWk8mzq39nsTzOuBSxGbcGL6nUJ1GBu0ymSA2
	brKirAPWAJQVLHRmTBycSeSMRs2CYl9k8qtJYRlm/A==
X-Received: by 2002:a05:600c:8b74:b0:4bc:2528:e971 with SMTP id 5b1f17b1804b1-4bdcf89135amr383414275e9.11.1798635200188;
        Wed, 30 Dec 2026 04:53:20 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcebd9c2csm533894575e9.2.2026.12.30.04.53.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:53:19 -0800 (PST)
Date: Wed, 30 Dec 2026 15:53:16 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Suwan Kim <suwan.kim027@gmail.com>
Cc: Valentina Manea <valentina.manea.m@gmail.com>,
	Shuah Khan <shuah@kernel.org>, Hongren Zheng <i@zenithal.me>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org
Subject: [PATCH] usbip: vhci: remove unnecessary memset() in
 vhci_send_cmd_submit()
Message-ID: <azT-vEQ685uMHwJC@stanley.mountain>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

The "iov" variable is a pointer, not a struct.  So this is just setting
"iov = NULL" but in a complicated way.  It's unnecessary, since "iov" is
initialized a few lines later.  Delete this.

Fixes: ea44d190764b ("usbip: Implement SG support to vhci-hcd and stub driver")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 drivers/usb/usbip/vhci_tx.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/usb/usbip/vhci_tx.c b/drivers/usb/usbip/vhci_tx.c
index 32e6fabccf725..08915fe51994f 100644
--- a/drivers/usb/usbip/vhci_tx.c
+++ b/drivers/usb/usbip/vhci_tx.c
@@ -72,7 +72,6 @@ static int vhci_send_cmd_submit(struct vhci_device *vdev)
 		txsize = 0;
 		memset(&pdu_header, 0, sizeof(pdu_header));
 		memset(&msg, 0, sizeof(msg));
-		memset(&iov, 0, sizeof(iov));
 
 		usbip_dbg_vhci_tx("setup txdata urb seqnum %lu\n",
 				  priv->seqnum);
-- 
2.55.0

