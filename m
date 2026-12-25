Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798205683;
	b=NwMkRAxf6Y02+1IYmQP8m7ok9APlYJV1/YqquBcckq3qe+dC5qKjg5GTeOe/JCfH01l+
	 /mgu7/fDZCV37/ZhaA6UKePckND3cS0BwjxM8vze9fjAUS941ts8DN4+FqLrmkOWvCHj4
	 JkFfMWM7LbHWm6Rqpj3OYWlWJh5XBaEttZYhp66DT0Kg0O2F8YAYiobcuKsLik0bb+CCS
	 OyBvzN3D+Xmpbuxm98IMMXKfo0Z/uGbjEIxPunCHUGJ0aelfBZ2d2edMkIw6nkO5fXqGM
	 1zOFVflxSR/necasjp6R1utJ/tyNhvcict2lzteDzRuGWFVm0EBcepGeJXvlMMWOQzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798205683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=f3mi6loGYaT4U7dPD0YLP9W2z8Z8Ki7cSf4HORyr3QY=;
	b=T5WkwIzpbctNyfOFAEakoaGX0ekeaAvnvkh10TkyxsPjf2n6zH88d9/k/OUXkdC0TfLt
	 MkMZjGhPu+8cTv3SXETOrFj9NR7PnGOT8URYmvMpND8E5NDpdbysf6p2hA3C3d48oyZ/4
	 9N1aT69iPtnJ3qNTxv47unL/SG/vmHFR3Cc1r3T3Y3ztQYvCc1SNZ8xOE/F7OH/iautE5
	 6XubtjpnN2BAHjmFTZEwhccoJN+/XzboOZIr4ju4i8vHV6wYyR6DMDRQnPasCZ5pOm3x2
	 9P/KnJ0f22uKqwNcGBrGp9R4H802ffztlpSz+nM5CDCZORTS3s5YAVBebrBMcGP5ayg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ylHuU84T;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80755606A31A
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 13:34:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80755606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ylHuU84T
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38431138772so4257196eec.1
        for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 05:34:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798205682; x=1798810482; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=f3mi6loGYaT4U7dPD0YLP9W2z8Z8Ki7cSf4HORyr3QY=;
        b=ylHuU84TJBfUlFlBhuHeT/9DbmmKyh5fHGs1+s/6nDttmaysiCh+wl+uo3Pn01a60l
         aLDBIfw7Xp0sIUH0mOezCdAIMKU027/8djSIVtfqu8P741aWfqah8pzt4bViOotJBOMT
         Ah64v/yv2aQus52hsBmYQ0PtKMYM6/RIw99XcnCHZVPnkU0o3tgkEOzsA0Dl/mp2zPtU
         Eu6ZOx3OIusED7zGCXMygnF1Rq5Pp15JCLQ2NB7V3wYgDSIVSU3qMGaFEP11tcdMWIBy
         ohwMJtQQoMG5tIjGbs2jA9W80zJbhHUS9sXpv3CvJDWb1s78K1OyO7Mhfsc3tRR141s6
         ff/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798205682; x=1798810482;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f3mi6loGYaT4U7dPD0YLP9W2z8Z8Ki7cSf4HORyr3QY=;
        b=BGDSbWVYFTqTfOoZ9Z3zcGDEkALxZuSnQEnf9wf1W2+x3lFO6hBrdDtVKFq57BL6jR
         mgkG0KsJFne4VUxf+j1pY3aPOnBUh2Rcd/jb0W1ElrhOc7cTDTv245m32q5/Cm5AApy/
         s3lYtHMR3V8sVoFCUcEAKiSKRp6iIozOgVjjsNCmIOIeLP6qLEWaMnbx9XnlID27/mK+
         LIrJVnB4eYQwm/20jTiNHu1T7j7SxVWzQc2Hrdr1PpHg2IySHNEIjHsfnislNPezWp8k
         9lrO4s/0t2eVFAFDldYgagiG9MZtNceaVsqoKp1XcSNUZq1SAxrzVsWigWf4Ah2sTEbV
         HB0A==
X-Forwarded-Encrypted: i=1; AL+hErEJyVlqVeQbJnZaF/cFb7C2oAOuG7c7uL17WWYOuxiYxG940gJi4Ay7ZCsMMPFzzUdwz1I80GOjV4c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWDKSKpIPwuAlon5Tgu7AT/0qH/ELcUaZx8OWWUNdewRlD31lP
	iO/GEqeQTbyJMncwAAiGhOk2p6KSWBb5Yn4y5nV3hxBA8DSbhrlPJG5W
X-Gm-Gg: AZFdTZeN7QZ4uaBKd2rsqeXYzQSGlDK6ZJJHIe/AqiR25GXqBpNVfvQH5O9a00o/OhK
	df6YqAcZPIjz6sJ2VIBr68ne1pSkqGfCwte3G960mpkp/biV8w1qL3mDWE3R6AvqXg5loH8Lp3+
	nzsFFl68brhKxjafUcxj5J0niNAL7QsvIoYjiEYY1+Cn4TBvY0jcNwzCBx6ASdVYkgNJJUPQibm
	00N3yHryrRlMqHRKnl1GoybFEhingtflSFjhU3DDAanm7MH4vYmFwocyTll01XSPaP4Xq8586FK
	Njbeiuxrp96OQ4YkVg5RmmzlQ4n/NeHCFtdRAQIHXnxbMIqd8MDosV1xtS64M6By7W+3Wbgt6qx
	qyeNCrnL/cpcBqcN4BS7kO95DzqtclLzf0zO+pZ2NptXF4NRFsXyLw+ByKpk1KqyXKSDMdEVTYt
	i6DZBgJ9o77oWGLAIeNNjl0SQF+wen5LfG1i4LI2l9yuWCRsnq0DI8qHV8Mi5tDREs7tqVqFtNI
	AI5aLBXtZoSVgUv9+xwiW0y5J81Mjk/oadBGQsx41PTUGMkwH6zojSt+vvRkVLkWfbUJjiqPG0M
	l1H2zjRRUccu1ASV909jD9pU+AUpQi+KUYN6/Rlfr3emcQ==
X-Received: by 2002:a05:7300:7301:b0:376:203e:7d7b with SMTP id 5a478bee46e88-38b181e9ac6mr15332066eec.2.1798205682425;
        Fri, 25 Dec 2026 05:34:42 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm58089787eec.4.2026.12.25.05.34.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 05:34:42 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Neal Liu <neal_liu@aspeedtech.com>,
	Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	linux-aspeed@lists.ozlabs.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] usb: gadget: aspeed_udc: cancel wake_work on remove
Date: Fri, 25 Dec 2026 20:34:36 +0700
Message-Id: <20261225133436.1077014-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

ast_udc_wakeup() schedules udc->wake_work, which accesses device
registers under udc->lock. ast_udc_remove() frees the IRQ and calls
ast_udc_cleanup() without cancelling wake_work, leaving it able to run
after the clock is disabled and udc is freed.

Cancel udc->wake_work before ast_udc_cleanup() in ast_udc_remove().

Fixes: 055276c13205 ("usb: gadget: add Aspeed ast2600 udc driver")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/usb/gadget/udc/aspeed_udc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/usb/gadget/udc/aspeed_udc.c b/drivers/usb/gadget/udc/aspeed_udc.c
index cb0da726e45c..dc55bea6ded9 100644
--- a/drivers/usb/gadget/udc/aspeed_udc.c
+++ b/drivers/usb/gadget/udc/aspeed_udc.c
@@ -1473,6 +1473,7 @@ static void ast_udc_remove(struct platform_device *pdev)
 	}
 
 	devm_free_irq(&pdev->dev, udc->irq, udc);
+	cancel_work_sync(&udc->wake_work);
 	ast_udc_cleanup(pdev);
 }
 
-- 
2.25.1

