Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796525125;
	b=wQyas8+JYiYagWAnVsuWhGFFkgUnHC+ULoEO2CYK/Vx21JmrYK7mOPdC+XZATy3RZScK
	 2CW/SS6Yak6oDu7LyS7hU0+fRyJkIfif1V3qSMnkmLok05+2anvwBupX2Av8TODhojMj/
	 U06ADHdsZ+sIU8GtRX04ibI2jY4BAMe0iXm62JELdiQXcdSwZV1dmeoktL4UhpsrBz7Do
	 1Wif+T1pcuFppPR6ggrTHYls0vrPWTMDNZz8D+uwRCoX+0CAYPprldheylWVcOwL8NQ5N
	 wvjnZbtNiV2V+SPrx9qoQaNeSqcOK9uqRrCDmc8r3dEqvV/DyFVRtI75OypKIRlyPtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796525125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LC3XPHmyLXW7cFu3O2tUmVn86NtTi6PmVoDCMaDsqMQ=;
	b=4d+PNhSRe82F8cusy4gRK1QVpmJywhMv+qOV5yGrfvcTXkLoEb+fexaqxGtZ3Z8u4nIw
	 eXjLtzL4n2F6BT5i3kcw0w05Xsi9/d9GYBek0tsvaq1rSdtJIWsd1NQPcehwRhbWB6fO6
	 PTk9m0qZeD5OAPtSwMf06PpUI9c0umgy3FKkNqSzunlblT5esaYyLWGD6Xr1qG9PdBwMu
	 xjHXYgJZjNXNFCbhVIxhKVUKQzccgWQEtXGNxwA+p9eBUzl0mHk7cfo4P/Sq9qdwgJp/A
	 COGSqxYZNr4ITHYsrlTkTGJBXR+cRnrRccQHf5lxk8HtHiaxscHNMpkIXCsq6k5hooQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=httkcnOb;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 693EA60A382F
	for <linux-usb@vger.kernel.org>; Sun,  6 Dec 2026 02:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 693EA60A382F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=httkcnOb
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38699cf08dfso3203959eec.1
        for <linux-usb@vger.kernel.org>; Sat, 05 Dec 2026 18:45:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796525123; x=1797129923; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LC3XPHmyLXW7cFu3O2tUmVn86NtTi6PmVoDCMaDsqMQ=;
        b=httkcnObD79H1EluvTDkw0JxqW2XAaN6AnXl1ToQuIRMMSgShbWmqDFppBRnlPbmwn
         VCPtoZvB+WsPVoAomTpKf53kOfMRX7otJTivAYcAPWD6KBTTItovQne7wzKgFLUZjAAb
         0at+sazXTlW4YKGhVBXZNppLTNE2WNW1W0g51O3IlBz212G7g94cycpFiAGVunYAD5Zm
         KBH3TgiNkl+wCDFb+Xl1GfB3u6EWXa3Yyhb1pEubOWYgM/spKwWcWg5HoCLdFAvobPiq
         pxszzIO2oVVDH1y90qbOdisHTW82M6OZw4GkdxgIH2xhbPdG82q3BuHq5t+/dkfR17aB
         baAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796525123; x=1797129923;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LC3XPHmyLXW7cFu3O2tUmVn86NtTi6PmVoDCMaDsqMQ=;
        b=CzV4sNzqGHf0kcEesoHb/mXxk9mDK9UgRQEz+eQVuW892ejYN6K1ifrvbDGza53TSO
         2r4wg55cU5tgkM2PXelJ0VCVsXPGBcWQgc6en/9wHZZ2YlQ0vwg2QcPa2+T3iX8hCjfI
         yRK0wM2zl4zXEJBDVGDzJ1gDE33CQA9wRKlwogqI1vFo79BivkktRaWEMxGTbl/MW5z9
         D4kALvslqyRZcht+HolWDfkTe3eE8+Oq44PJMTKi3n425hDvoArOd45nN3WOr7LeiAIZ
         2DvHMfoi2NrleGjG4BXZ9j8ysT59R6o6y37DHUeFsA9vfIwiu/5awoMSQbGsl08L5vEr
         d8xA==
X-Gm-Message-State: AB4q+uHXfF8kI5Zo3uWgjsjwY9dhp2jANiTA4IAv7NGiqeZDWKl29+xW
	chikC6Ot8DqT2fgRtCrhxOB2vepLxQ3hTq76RmQcat3hpaI9MvwPn3mxI78KeQ==
X-Gm-Gg: AZFdTZdo8vXQ5BBiar1zfNq5ykgjSRz+S7CC6Fz6MwbfqRpLmuBruoPwRfYUtPsBNHS
	baTiIIdlAhK/ZWfyj7AAa7/LaSX/kXO6aA4GNXM4euxxJN46GtTGzTL9yWhhRyh6Yd7VwP8OIOW
	UWch9IIBfLkZN0GMK4FXaDmF9cxicY2wnMw9E2QrX7/c8GsXD6A1Zpy33XbsVU6FcFKGQY5dghP
	LUG6Cy3yuON0PcTn19ey4Ccgen2lmUQEJ/Y+9Gx2AI6+q9kjUJtrkEBfwdL7gZPjhVX6jfrT/9Q
	7xH5NbjSqBCHMN75tuHIXrWv7fgRPypBK4TDs4wF7//U8IxMak9V4NMCOKePXyrRjh7AeFSfSUw
	uyr9DyHBHA/kmRdii5h5mOD6DV9WgCG0yopLgyA7qPGxQwa4RamMcaUCjQcxEmxSvjqD/A+3uGz
	ho4wEKksqgxZxvD5VuMOsuS1Ez+w+MCECQ25dTBFg2OSWZvN//EkC6S+LZjzOMyxkKCK/15xQNC
	XWctdzgIA+DamkLp3SLLsWE4mz3+i1fSPxlSYqEDuu1/CxK33Z0qGAxe4edKHIa2KXVViZJKDsg
	CkeKInXI+oKUY6H5pd6WxC5gLsmxGH6wpy78oR6rG9+ZM5YL+xACUMjy9OKT/66g/g0WIICuXdz
	mQOWI/uu+6iJXSCpjAKHiadUxqi6g07Bfl6WlOT5Ds+ql/CXQHJs1Yro3JXNxyDavGdls5414qd
	fwS3s=
X-Received: by 2002:a05:693c:63ce:b0:386:1920:ea0c with SMTP id 5a478bee46e88-387521b3e38mr5426117eec.37.1796525123428;
        Sat, 05 Dec 2026 18:45:23 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm25637026eec.8.2026.12.05.18.45.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 18:45:22 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Bastien Nocera <hadess@hadess.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 12/12] usb: apple-mfi-fastcharge: Simplify match and property_is_writeable
Date: Sat,  5 Dec 2026 18:44:56 -0800
Message-ID: <7be74b3b899167a181d41b1c32da6099602c02b4.1796524906.git.rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796524906.git.rosenp@gmail.com>
References: <cover.1796524906.git.rosenp@gmail.com>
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

Check the 0x12nn product ID range with a mask on a u16, matching the
type of the descriptor field, and reduce property_is_writeable() to a
single comparison.

No functional change.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/usb/misc/apple-mfi-fastcharge.c | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/drivers/usb/misc/apple-mfi-fastcharge.c b/drivers/usb/misc/apple-mfi-fastcharge.c
index f6355db6ec99..41eb0d56f9e0 100644
--- a/drivers/usb/misc/apple-mfi-fastcharge.c
+++ b/drivers/usb/misc/apple-mfi-fastcharge.c
@@ -154,12 +154,7 @@ static int apple_mfi_fc_set_property(struct power_supply *psy,
 static int apple_mfi_fc_property_is_writeable(struct power_supply *psy,
 					      enum power_supply_property psp)
 {
-	switch (psp) {
-	case POWER_SUPPLY_PROP_CHARGE_TYPE:
-		return 1;
-	default:
-		return 0;
-	}
+	return psp == POWER_SUPPLY_PROP_CHARGE_TYPE;
 }
 
 static const enum power_supply_property apple_mfi_fc_properties[] = {
@@ -169,11 +164,10 @@ static const enum power_supply_property apple_mfi_fc_properties[] = {
 
 static bool mfi_fc_match(struct usb_device *udev)
 {
-	int idProduct;
+	u16 idProduct = le16_to_cpu(udev->descriptor.idProduct);
 
-	idProduct = le16_to_cpu(udev->descriptor.idProduct);
 	/* See comment above mfi_fc_id_table[] */
-	return (idProduct >= 0x1200 && idProduct <= 0x12ff);
+	return (idProduct & 0xff00) == 0x1200;
 }
 
 static int mfi_fc_probe(struct usb_device *udev)
-- 
2.56.1

