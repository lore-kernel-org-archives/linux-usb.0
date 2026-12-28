Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798447429;
	b=LFNjQaaiC8DVffoc7Sera8rKDbeCM6oy1Yx352D8hQFJbR9LsyEMgX+MTqKrIyN2+B1R
	 Am1Pr5LEDECNZ/FsKp1CxnsHQ4BC96AcH7Lm7S+Y2SIr86ujZLzz6llqa/4Rg0t7cvZqV
	 hml0FdG76CzLDrJJ3ozgGKKrxGgEmpf9fL2lk2B/Gxu+PJXFjlFNGRDYuKMfN1khoQpd8
	 mpHPIklZvdJrXGaIVf53b73x7h4ZjCX9MUaYB7SHNuM3w8wqcFJTw3+p3qxsDacnfDYZj
	 dnGcBknimCq2FPuWeq5R6MWSIj/jcRPuSexaci2LgvoT6QDXEDo3heOaPnuS9ymbKtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798447429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nLD0blpLcXRHipEjAFQpiZT71Y8POHQiNMRQyJENE2U=;
	b=uhg6t9CDMJAEdvW00Bk1P9oZPZyeCMkR/Snc2C/wZto1HKo0GV7ACEoem1OfZo9GxHRM
	 8uKIbo2TW1ESM9XAn1H6z0Oqr2Ru9LO6sOAzU4y7CNBJse1n4R0ZFjDXJnYDt6zkYzrEq
	 UIYeJcmZwrSm8tknub3jig1gexBYTDIK49MWHS9EWWVzC3pn6NzPedAepJE2m1pt9anbY
	 nd5Jdr7sEPax0e95FuSB+PVzkaPqwopUc7BKcQu1esE2x22iS8yqKHm0n/4QQEKV8JXIs
	 IH8BVeH8KTTBdyr6l7vkSFvbWRStuGlBdjsHGyP7itoz2tSE+iL/H72+MVLVOsEEz7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sk0m0osw;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B5C8606A31F
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 08:43:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B5C8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sk0m0osw
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c56bf0629c1so869135866b.1
        for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 00:43:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798447427; x=1799052227; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nLD0blpLcXRHipEjAFQpiZT71Y8POHQiNMRQyJENE2U=;
        b=Sk0m0osw145eN8XGptK87YHrzrexBT88m5Z9nQWInaUzqHABDo7Xuh1Z1FgI6o0Ow7
         ZwAF9MBeTermec9uoawJzqh/eFCRgC2fjmzX+gJAGoSIBrIjGRDLHookrPtV+4HBkGeM
         WzwCtKbTsZ5xB+MBCtKHYdlsxcARoyaZb+mjjDERTZbiav8Hu3oJufHFg3ssDHEdq3bP
         RhHC9kDdY/TeF62IhDu+nuzlsBVoLinLCk/D/q8JIIiZxIMUBwMv9CwPeLMsRWsFmRh4
         ggCZf8yTpev/PDxWfDjoWkhM+XnDgeRt98AgesYDrcyQ+fD3BdvR/9FIedJnRdjbiJab
         mO4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798447427; x=1799052227;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nLD0blpLcXRHipEjAFQpiZT71Y8POHQiNMRQyJENE2U=;
        b=bxxxUmjkoz5qO5CxP2bdIG0XbGOftisk7LMUDF6qreMZVufOgZNUnQi5xtWRrHlI8z
         I1jAy4KEZlm16NdPT0HHRoP1rnnthbM/tdip77HbQopVj6jVJ9jX5vl8ZxW7pMqKb2rI
         uSZX5AWMhsMZeOgrxdsoMALfQsrNti3Lcek5FgVo8ihFRZ26yLEZBdcU1B5Y1KFr+5Bx
         X3iHf+RCqOBhsNSQBVObiGVaBBkYoEdIvSO3nla/VuglC2s/C6z2OIVrIYJ/xFPjY/TR
         f4hEjG7Ktebzw0m1ExDJ/u6kB6WWe8knY9ggfG+nlVVUFlAHZ0tokbYUcuSrIexaJ9H4
         beWw==
X-Forwarded-Encrypted: i=1; AL+hErHldXgbhbo2ser9dLMMWBQ18Uiixne9+W5kVsV7B/WQQ4arIupETZFmnk6TIXHEvVH8aS+U3T3/KAI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKcH0JWQeWA45bLKjWssYXrtS3qs5qE4DRM5eS6MxH/ASzbP94
	dZ/fu6d+QyPnnv/y4+EOt1cazfKyLklvEveV/wOhPj2zw/cR2kbCriV+
X-Gm-Gg: AZFdTZfwD2yjcO8FeeMXkgCew5l8XRmM7RiOCx7ZJmMLlzrVkbsaaA4gPbyKhDMLRaj
	q/GOQw6YvPpn5XYL5aFP35dfwIYHJr6NQS7CP2bbObjkluICYEVX+v5zYaQ5Y7waDgK5xXa+grI
	HovYpufFgXlBtY1WqT6mAGfI7XjYLXW72Pxmb0ebTIV6MFr3tsp5MW3qh4+awPiKJa0tg45FIn7
	7E2zOSGN/o/vBC6miqi4w4pV0rHbmG8VNWHmjGo2sb/85B7qFNMIZuA056pwHWgHaoGOr7YZHZt
	o2rASbKBacU74qJBwZxr/x6jBFcx3ReX5yNTwaXn4L6c/oO4S5laM/JmF2u8vbGyZQaUOo+JS2z
	ySm29fqnKSxd4+gBcQxNChivf5vWZD64QtWlTQIhbj6UlUQ0VsYj0i0YwF9E6ucWo2LPruEbgpp
	GplvK3TJkFxHF/GSGE9krNaxHY8heVtz3IGhSCzLqYYYd37kmXnf0hKQgcZjXgDauEB+TFsvMXI
	a052GNwmgm7qKCMXp53YIc48z4y/LZ6Vw2MixjRRO9+1M5CI4VlIa+/DQB2ABChItgD+k35AAY8
	oVItmfdX4B0SYySK9MQHUyoE3glRaRls1jKtYJOZWo0/A8QwE9iCJIQT1MrAnZSKG221nqlapxE
	ITIl16A==
X-Received: by 2002:a17:907:ea6:b0:c59:b492:fe78 with SMTP id a640c23a62f3a-c59ea7f8778mr1153646766b.13.1798447426646;
        Mon, 28 Dec 2026 00:43:46 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f33b6sm763120266b.46.2026.12.28.00.43.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 00:43:46 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH v5 1/5] usb: typec: qcom-pmic-typec: keep the sink attached during Hard Reset
Date: Mon, 28 Dec 2026 13:43:32 +0500
Message-ID: <20261228084245.50421-2-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261228084245.50421-1-vladislav.poplavskiy2004@gmail.com>
References: <20261228084245.50421-1-vladislav.poplavskiy2004@gmail.com>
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

After correcting the Hard Reset frame type on a Xiaomi Pad 6, I saw an
Apple 30 W adapter cycle VBUS 47 times in about 70 seconds.

When the adapter drops VBUS during a Hard Reset, the PM8150B clears
CC_ATTACHED. The driver then reports both CC pins open and TCPM resets
its Hard Reset retry counter on detach.

Set EXIT_SNK_BASED_ON_CC so the PM8150B checks CC for detach while
acting as a sink.

Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
---
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
index b5d9ef4..a70427f 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
@@ -652,6 +652,8 @@ static int qcom_pmic_typec_port_start(struct pmic_typec *tcpm,
 
 	/* Set CC threshold to 1.6 Volts | tPDdebounce = 10-20ms */
 	mask = SEL_SRC_UPPER_REF | USE_TPD_FOR_EXITING_ATTACHSRC;
+	/* Use CC for detach because VBUS drops during a Hard Reset. */
+	mask |= EXIT_SNK_BASED_ON_CC;
 	ret = regmap_update_bits(pmic_typec_port->regmap,
 				 pmic_typec_port->base + TYPEC_EXIT_STATE_CFG_REG,
 				 mask, mask);
