Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489904;
	b=fY0NBiigHWL3WZ87L/s9EEGFXmlPcAnK0opTm652Lfqql9s1D92VYwUc8xWiIUYknbA+
	 +wMfduy1Wh91DYyPqylrhLXfTGEzjnLcfkMiQ0SCRQmGoOrMsPWHu7Dqj97BMWaVQCf4N
	 YrQ7omtOMHN7Qkl4QatUaORcoSy37L8R0wjR4jBlTqvIGov0BLU9gHbLTQtQngoj8IihV
	 MlYxu63zTtXZyr4ZeDVkE6If2qihkvMy94rgNa1Ru7HyKAuzxQ4PKeT5pqAcZwKgr5mYw
	 g2WZ7TJkCqzogEDjcT9DXMfexV9Bs0w3z8EPULKwYmAa72RDL/9ljWsMlCIo8e3ikIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ztdok55MGnFfYwrJ8Qq0gr+XCO1zieIG0ic0/i9olnQ=;
	b=LDxlfvVCG3ZtuazDZyyrrHhiGqsjKLATtOgGDMrY7xv9FX5tjKqnKSoCh5vvA+cTTGe/
	 GTraGn4PJPtT7eJEqPk30VLNH3XvHs8u6jwtraza0UgnuPkkcmJLKTQyITxHWGVdE/UAi
	 8yADRFbNI3Ws+N1IFhEOynDiFaSvNRYBbdCyqR2yfB68gWLnjMpRt+cZKh46FUzFeKZcy
	 N7wAHZXkNqtWdkarP2ROBn835AtQaDCqSSxeZKjJVW70wcCqev2Vp10mHPLepT9MWFxIP
	 p42UBzfg9eJhFZPEu8cXUouzdh0PTZBt2g0DszRZFJsfHQhIEEyPEqunLRTrRGYDUGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tjbxynCU;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DECBA606A329
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 06:45:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DECBA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tjbxynCU
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-5365d26ccbdso5753781cf.0
        for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 22:45:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797489903; x=1798094703; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ztdok55MGnFfYwrJ8Qq0gr+XCO1zieIG0ic0/i9olnQ=;
        b=tjbxynCUd0PSXyJ9r2WMowJLi0AF8p8nJE9KFIt9iyiS7R8vk/pvRmbSK1ufwA9rZu
         QwrYTju2v5muHFDdLkQudR/1rv4sNu5kycyTYP3kq6r7p9SQqe3qXn+pMBDluCJZNksG
         DcrRxoruGTOdF7XmgC8gID9h9NdOe4w37o0ivVfOtRFnQoYPWmVyjOYj5QSN02UrOLbi
         xpZpdhatPIlS8VJvihsJbRZbWrB+oe1+x7omjmmyV7ee09iv2Du7Rn7SM1JDrv0xXjAI
         n4zLHB99zfspW9wdu+phjR3WKmj9x4jYZwklFnRjGbsXEO/6hddb2NEHXb3IvE+qIsan
         d28g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489903; x=1798094703;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ztdok55MGnFfYwrJ8Qq0gr+XCO1zieIG0ic0/i9olnQ=;
        b=GPpBz2NgKnjhZnQ79DUJwzmij/aqqqvhXWT8FMFaDCigfbBUe/61BZ1vaaJXp5bL06
         23h4/etSNKl1NlwcNpWvZkwm2NYgrIQ+yR8PKLAs9mykNJ73n/jDWeB1cYrD5FnlEC5I
         JO7UHHFjARwIhmi65BMRm9HcFtL0UEDB8NthUYsBjcL1BSQktb0ahiU121Jckrrd059v
         eRnX6q/oEjwa1uChGlbtdCj7uqnCORzx9GMuaesTvr2nElXBbQ4w9bk1DRDt5PqUl3P8
         z7/swDAmCLO0V/t8NOg0rsX98VIUZIrTZy2AoUyFSZL2uj0VQROAdyepYM/5e7esJZb4
         uAVA==
X-Forwarded-Encrypted: i=1; AL+hErHqV4ZKjcLueIrlvArNRMudib3nuXOReCOMyyynCu9J3TR3K3t2/nL5/bB+Di+Z2+NER3ihi7dYRec=@vger.kernel.org
X-Gm-Message-State: AB4q+uGp8ZnOW1L38oDWZosQtAsMjHiMLKLClkc55YspmywdDGscWUJk
	UDoD88ZIw/U/Hb2K4X1RK3hjoRecgwjbluYYupmh4n5qrdxQ223HBZzz/UB03Wjf
X-Gm-Gg: AZFdTZepgCWLSHvlwfsTy+u33mWRx5pd2MmeXOY6QHMqdLooSPxSRS+3aFSY1GRxs4/
	olBLaIewyb3+fk7WI4e6KPYsNCopq9ej/g5MP/R0JKcvGnRAht7Nys6mWfgq8O4w1LbKzLI+RvJ
	snmt4FhfUUIDBDR5UTxuBxtXVL9y3/+Nzr+bQ0pdJsYf32bg6BT904QuvpuxBE+kiCEBNzqrsSl
	6oGRHkWGf+y/E4eRpUtqhl3OfGHn8bRWu6woKQKBWvw7g08U/Q27injpDcfTnGSUbQ1or/j6JFj
	Fs+yhE7qzDdffHZjmt2K97mtB8xTc0VcAbFuK6J8Cq63F7RbwhW8UnLDb/v9nqrOA2NVTFU+oz3
	do6Gi219zMjjjGuD3RlV9VBJFAeu83BeQUzvSVF9WVJbI/cheWURYyTshkit2ASkSU/FQ86SuKy
	kbvW0+yBx2029IoBJ/kf/jxsdNR+LiW/KKEnQ7A7Mi8JqEzJtpWXnYpSveQpk3hEqc8ewUarjUN
	MRZUoFIhUeNdud/0pVhtwkyAHFYXPD4QEluPY6Yo9JVSB5DZaGjPcBIaUFpRxNh1oID94jVP1gc
	up6H+NToowa1jBcLEJkU2R2eAy+IxhVEmx6DXlUJMmwIT4UDVJ4VDsSSmX5+xmizP0Ba5Feu3P5
	b+P7/Mg0=
X-Received: by 2002:a05:622a:5cd:b0:55e:c53e:6b5b with SMTP id d75a77b69052e-56050a1edb1mr12098041cf.19.1797489902738;
        Wed, 16 Dec 2026 22:45:02 -0800 (PST)
Received: from [127.0.0.1] ([135.136.37.44])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0b1e4dsm37542861cf.19.2026.12.16.22.45.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:45:02 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH v4 2/4] usb: typec: qcom-pmic-typec: pdphy: fix the Hard Reset frame type
Date: Thu, 17 Dec 2026 11:44:39 +0500
Message-ID: <20261217064441.54496-3-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217064441.54496-1-vladislav.poplavskiy2004@gmail.com>
References: <20261217064441.54496-1-vladislav.poplavskiy2004@gmail.com>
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

The driver selects Cable Reset (frame type 1) even when TCPM requests a
Hard Reset. On a Xiaomi Pad 6, an Apple 30 W adapter never cycled VBUS.
TCPM gave up after two attempts and the port stayed at 5 V.

Set TX_CONTROL_FRAME_TYPE_CABLE_RESET only for a Cable Reset. Leave the
field at zero for a Hard Reset.

Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
---
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
index 435e076..07eedf2 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
@@ -199,8 +199,8 @@ qcom_pmic_typec_pdphy_pd_transmit_signal(struct pmic_typec_pdphy *pmic_typec_pdp
 	else
 		val |= TX_CONTROL_RETRY_COUNT(3);
 
-	if (type == TCPC_TX_CABLE_RESET || type == TCPC_TX_HARD_RESET)
-		val |= TX_CONTROL_FRAME_TYPE(1);
+	if (type == TCPC_TX_CABLE_RESET)
+		val |= TX_CONTROL_FRAME_TYPE_CABLE_RESET;
 
 	ret = regmap_write(pmic_typec_pdphy->regmap,
 			   pmic_typec_pdphy->base + USB_PDPHY_TX_CONTROL_REG, val);
