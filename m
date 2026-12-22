Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966815;
	b=NAQ3c0fWry4SizLKxzleJ6uIiFsHNaZUXSKf4/5wlvW6rYugNzTJaHgi+GfaNC9SKwCc
	 K6pJ7Nva0sNBWDunb+2MmaJ6d3Xv83IJ/EW4lOzzt5515+yiFd3VPYkCm2KNiNhvADd2P
	 qF6iwBMvCnQmEpXSovabPLwVhO0oBx9h1fE+kV2A1e/737B5mBWdqhuv6Jkit+bi6ocwy
	 LiVBbnaP69A5Y3OI/8DJisWfuuVk5vIhljYrKt7VxW7dg3l6u92X1m/2n1n53RVgO0DhQ
	 E3Bobto1Cg2DGSKfeBoGarA+MTcMvlXCWIKU4g3uQ+EkAQKeFX/kQy3nWaviZ0RY53g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xJ6ljSDf1kna4sgSxPM+D26s1rDh1ueesQr3VmBXquk=;
	b=IHUY7cNRLyRz1mXgNOc1HmwMs3UpTliw7P9Y+yjSKZDVSDogmjwx78IsQTGjTQ7sIAig
	 tnn6VygcyPKBgAKcLw0DH1tsY+/a86XNud30fh+7zrB5Wpt0zyFYoe4KjOdjggrCcxW31
	 yR5P4o/I5bSoDa3m9Mwt6xwaJaSjCmWJ1JQTNrzVWY6iK4XcSe7HChLT/RRPdfGPXllMQ
	 iYoC18gseYqTivxzSy0uyj/1SGtOzZyiSFJDfGdGCUmgn+ENzKcPSpFUOiLf7LC0j3/oh
	 lw94kLsM0vcoY35EIm/NWqpgxdnhPhcFURAl7mzroI9/x41eriedrlu0b0yA3Ikog/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="w6/XCE2/";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E24F2606A339
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 19:13:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E24F2606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w6/XCE2/
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso529983f8f.2
        for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 11:13:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797966813; x=1798571613; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xJ6ljSDf1kna4sgSxPM+D26s1rDh1ueesQr3VmBXquk=;
        b=w6/XCE2/kH/V8Esn5n73DKDrlwtBKnsZ3B5IlKbTSaOFBSt/kgzr8uIM/e7Zfk83oq
         OEJsWBVK+Mq/JLqq1HT/eDFctPTJkhEWUGrDGKFEkHDi+NYOPmEW0B9Yl9T0bCI4i8IF
         q2H1zrQY6CD3niXBrac8EkVh8457ePFjKpZL5B6EoLO6JKpeTSNYcm0XjudOGNUiDGfT
         ROafld2cwvwjppdXSgwQgk0GFuZl0Hy9xNabLuV8qdp2TUuqkCPzfA+YWTn6yow+7qpU
         Ujz9Oxxa/Ib+t5BtgbSe7q06X1dMgf0n+CoDJwxurepEJtM2UASbTt0xSDtM3QN5kb/R
         JCRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966813; x=1798571613;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xJ6ljSDf1kna4sgSxPM+D26s1rDh1ueesQr3VmBXquk=;
        b=xlo//hfMgjBJiK+/ohPhp5NzDkq3rPRtJskN3GbkG5iewqq11wxJlFiBaeVLURJEf3
         srZmP0s6F/CWxFzeFdYOhKXTUD16Pdpzn8Z4nbIO8gRuYOYaucFQ0EZkhpaRlrbXQ+/Z
         b9SojAl8d5+ChNaG/lcT25ZZ38fm7BUyVyCydk8cj8V/Bn2AvS8fw4S+GaY/0f0t/+Gi
         y4SCQFqt0qZ8I1bh6AWZcOvBAI1EuSiH6FqAIhGcPG8X6JA811sVmlH5BA6cZXJMN5Z5
         sF6ublaFmTsqUiFmDYHNRbkJfHvETyf0v2pluGdb0YoNLDUTUuT/5XoVM3jAETwGVn7n
         OWQA==
X-Forwarded-Encrypted: i=1; AL+hErHsVOUzw6cGzLhlYqLR9ixOzxALNp5Dzv1w8bVCEpsUc2ZHBIZ3Rln847VSX3zsehZ8rM9tn0LR+jU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqOnJyvtqS9ly8YZhgwgW7AN7tq0GhegPnmJs2cTaK7/E1ucal
	aH4r4G3if0ddFtDjicW1rLAYK61aqY4PhaKu+aPPHiaZ7jmmkXlAsrj2
X-Gm-Gg: AZFdTZcOBFviRKUyEXngvWwfwXoR1wWNOjhmhsUhrlq/rQqDC+0D4OVxtrPLtDL8Azn
	Tp9c+axSWuzjXGM/U7Vms/rnQNytU6H+PNQWG7gLjJjUvHxA0oSIVHLFI0jqwi5ytCCwxXquo9A
	Flt7kGKSevP0aBl4WeZm27QGeKiUYZPv1tjtYdtthQet/JuSsSJdEa9OyBLGjT3UOL/JeDKC2H7
	2Q0EfjAi8axgbEqmsnRLVG/EgH2I4yZB4pjkqReWp98yckOutyGLXd0uUR4wLPCkbCvh2QT6Kw0
	HQvbTG1hpZIinYh0RUq3Lt/BwozfA7dMhrP7t2NBjF2Kp2VbdDjY0YBBP2vZ0rqHKVgu03vC0tP
	ajYg1hP7SgJ1qCVReK/OJfUY7qk471cV60TyoAqE8pmnYXXJ15m599pv6TBwh01AwkxiY5xu8Nz
	qlE+U59vyBYqNVs6kOtZKvvC49jcfl20kd+bAYY4k2wrz0XtUyPFxy+YBwk9+KgaSHfElrlkDP0
	z1IB7ZJpTxDuExsttOKiad5n9Dkq6d3hHjOPtPppCmcuzVWpFuaBBeK9GwpSRwO0oX/WpiWzH0p
	AGpyhq5SXJM1Lys/XoFarTm+lMujgDI92fB/MFNDotrS6IAyR8RTjGhyimp9PZBedN5SrKUrBRD
	QCZux8gjOoFUaJNRUAVqlCkO62lKGN6hnY1/lsKQUgPQOKuziAoVrqk8tPXfUQ93yujk6kImCDq
	iF/+MI02quHAx2cawUbRNPq+Du1ZlxwBv9dg==
X-Received: by 2002:a05:600c:8709:b0:4bd:cf90:1525 with SMTP id 5b1f17b1804b1-4bdcf9018eamr58696265e9.13.1797966813201;
        Tue, 22 Dec 2026 11:13:33 -0800 (PST)
Received: from kali (adsl-218.176.58.241.tellas.gr. [176.58.241.218])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46fbcbdsm148840555e9.4.2026.12.22.11.13.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:13:32 -0800 (PST)
From: Lefteris Koutrakis <lefteris.koutrakis@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org
Cc: Rosen Penev <rosenp@gmail.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Lefteris Koutrakis <lefteris.koutrakis@gmail.com>
Subject: [PATCH v2] usb: fsl-mph-dr-of: don't fail probe without a vbus-supply
Date: Tue, 22 Dec 2026 14:13:22 -0500
Message-ID: <20261222191322.89219-1-lefteris.koutrakis@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Since commit babf965320a6 ("usb: fsl-mph-dr-of: add regulator support")
the probe calls devm_regulator_get_enable_optional() and gives up on any
error. That function returns -ENODEV when the device tree has no
vbus-supply, and none of the PowerPC device trees in the kernel have
one. So with CONFIG_REGULATOR=y, USB stops working on these boards:

  fsl-usb2-mph-dr ffe22000.usb: error -ENODEV: failed to get vbus regulator

The supply is optional, so just ignore -ENODEV and carry on, the same
way dwc3-generic-plat handles its vbus.

I ran into this on a WatchGuard Firebox T30 running OpenWrt, which
carries the same regulator patch on 6.18.

Fixes: babf965320a6 ("usb: fsl-mph-dr-of: add regulator support")
Cc: stable@vger.kernel.org
Signed-off-by: Lefteris Koutrakis <lefteris.koutrakis@gmail.com>
---

Notes:
    Sorry for the quick v2, the Sashiko review pointed out a cleaner way
    to do this.
    
    Changes in v2:
    - Keep devm_regulator_get_enable_optional() and ignore -ENODEV instead
      of switching to devm_regulator_get_enable(). The latter falls back to
      a dummy regulator and warns on every board without a vbus-supply
      (Sashiko review).
    - Dropped Suggested-by, since the fix is now done differently.
    
    v1 used devm_regulator_get_enable() and was tested on the T30. v2 is
    build-tested only, I don't have the board in use anymore.
    
    v1: https://lore.kernel.org/r/20261222184937.70785-1-lefteris.koutrakis@gmail.com

 drivers/usb/host/fsl-mph-dr-of.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/host/fsl-mph-dr-of.c b/drivers/usb/host/fsl-mph-dr-of.c
index 7d46586e2e21..f8d44a011ba2 100644
--- a/drivers/usb/host/fsl-mph-dr-of.c
+++ b/drivers/usb/host/fsl-mph-dr-of.c
@@ -248,7 +248,7 @@ static int fsl_usb2_mph_dr_of_probe(struct platform_device *ofdev)
 	}
 
 	err = devm_regulator_get_enable_optional(&ofdev->dev, "vbus");
-	if (err)
+	if (err && err != -ENODEV)
 		return dev_err_probe(&ofdev->dev, err, "failed to get vbus regulator\n");
 
 	for (i = 0; i < ARRAY_SIZE(dev_data->drivers); i++) {
-- 
2.53.0

