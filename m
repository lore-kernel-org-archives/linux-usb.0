Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489898;
	b=AfcRT3KAQ+lVtFjEVtbaej44Ea5IBaaV+8f+KgolRtVHuL6HAKiHh0PvURUTbWODzNkt
	 PHT15ALUZlfacm43czS+BCKb8O1LXjgVw/2DF4Vf/B1iChZi4tDNbjc8QbQ023NOqLInV
	 OsIHwpauijV6LTB/1GXXGoZIusig14pSrWb6fEJj/rT9uCHSdWUJylsy9vK4jNngbBeyv
	 Mujes5wE6mHOZpexr9wIqC/czyMHmxIcZepE2KKHbboDqThf1IIAoATFInrBtbRmqlGhD
	 hkkurxpj5KyEmvI995LM+FglTafCqh8HJ9WQFmX3Z2ABdxyCDxom8xskMFDX6FxIX+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S/hGPnDzQFkKmA0OgQVeIWS+2kMFyJLEIhKfrHGWUWs=;
	b=IAyXsMpocJBL9S5VYkpjDzd7PqudNTaAZCy6C7VFAA2le/1yWO6BWspU8MUCX60uhIXU
	 dJsbY8xcumjDMAhLQ4rhYFisYeMMB68j2eIP1Kd7ozo3a4FV3mcMhfxmTP1c/+f43qxN4
	 LE2bCEqqT4OFwLnWv/0HN2eJRrCXbiOp1B6tyfl59LgdlY3DaEBBauUf9BNRk/josECvO
	 ByREBmoI7pjk9aJPUZYlrubJ9ygV7HztLJfIvcGSbfhBLG6eDpVzNgOPGmE2YonCzf+8v
	 TzfXescDxhXeDeG5l/CEM8MJC4SqFb2T2JKYlRke+V3u98JSf7x101Asyg+sq+8P6tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CukpAE+f;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2146D606A31D
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 06:44:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2146D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CukpAE+f
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55fd54d5d91so4535001cf.2
        for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 22:44:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797489897; x=1798094697; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S/hGPnDzQFkKmA0OgQVeIWS+2kMFyJLEIhKfrHGWUWs=;
        b=CukpAE+fcXFAgZdF+wlT0Ahake6ljcBbXg7GOGfl5glpghNO/E5N3zzVwosqzV5QpE
         pqJZj1vT9sTs47grJ6cSXebIFXlnSxxZ0/5NwxZTUdLv2B5Gf76SJZqeuI/5hZVKJDno
         yIcKvtuHy95lpk/tlxFOonyDot8evmmhzAcirE4nTMkN4gvHzDt9vRgQrBiBGDM+ZWMq
         pRryk5J+tEF2P55Kg8xd9o+I+If0rtTG49na+HLni1PQB+SctuR2DsgweZH0kqzLt0RY
         OHyzpXjKxAmPDm1vG5taF9txY2/YjZshKIIzDXsRFHk7ri5H1p0h7nbojhULkKPN1RI7
         Caog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489897; x=1798094697;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S/hGPnDzQFkKmA0OgQVeIWS+2kMFyJLEIhKfrHGWUWs=;
        b=bda7jwFXnzyBH15oM+zo15yIRTZ/YDJXQng1+UbSGAt07VWonsub+dPbClLHpUKBPL
         2h30MWSRsB1iFti/x7VY89AryPaAJruhPoL5HTEJF455o7PMWYpRaqGF82mIiA4eF0rO
         E207hGc5k8nnV6NvlcdnohA5XTTVNxmLTo2di9Vkt+8yb/9MmgQCNU+po+nzaEffaPhk
         sAPdo5agxY7XXx36I4x/LDs5Ctj0C2QaM329LCMDHSBs/wsQMefcR0iCkAfbZpHc81v+
         uL/KHp80aiaP1Q4ji+Omdhot96vF7bJjWsgmM6lF9K/af41o6Ea+C+U8m1upCWLDt2mN
         KaAA==
X-Forwarded-Encrypted: i=1; AL+hErGzvJpCt4wstdUZnLq1a9aR9Am9E4AIY7DlnFgT/hKIJX0ubLctWqexAE3u6TDguy0du4ZCXuT7Ve8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBKPRcCX1rRWSkxv7xdVK3O3/Sa6p33mBbDTEkmSFZE6uQdbI0
	3Xj0h/w709m0YLHstp5kXvM7uQGlLLy8y9XQ+FSmvMRzhDx7Es2KXmud
X-Gm-Gg: AZFdTZejbUpU2d3FNHTRSzCWVAg4Yg+fs0PibH0QV9awM2Ai5MkErh12n+Zyz6yTXZK
	6WMppvp6ygDczSo7D/A//HvyggkYwtOVU0q/jdYxDm3Pc+1rbWKZS7eUkJOLlgu7etnKCU5Lvoi
	aprkENIJD2LheSM1aOsLaG/ar5dgqCbQOn0ERk9faqgn2FrDixgPAJrAVA7Zcm3JcletcegBTCE
	GI1tK/lS29zPShDJib/yRA4MwRTxIcvWMnmKCUE2iDib0zWIVs5PuLh5mgdUl+v04igr+pKU8hX
	mODfLsW45d3y7/LQerSwYAGEWSHRt90ajQL7ev+I8ENf/LzzJvM66hDmKrgahT3opJStjq8qqOW
	ymGGk2SovPJIyghFCEDrU6IveHczoPCdZpWE1BIiJF/Uw/ljaOCmKuEOZ6GgiO9mCvNnqM6Dkw1
	YgbNiuiycVjbbasemrPLzeNLqD2jVtzHm17glZ5IPQIGHt2UEc443M9LIcPvYvaofRXAAkJk0K/
	sQaWQ7CTZ/UfAL7sCt0OVFOwt2zxY4culw57+7E+otCec+3iPFvfnHkxfivBY0K+WajSLNsK1eO
	l1t2QTJjvNE3IjOipbmZQmuj0J6awkxoEWLLO/qtkIKgc7w0vGDmFh61g42OQX6XTLMUa/99e0s
	vEOoHmOE=
X-Received: by 2002:a05:6214:4a8f:b0:923:e7a9:b412 with SMTP id 6a1803df08f44-924534d7d7dmr16893226d6.13.1797489897100;
        Wed, 16 Dec 2026 22:44:57 -0800 (PST)
Received: from [127.0.0.1] ([135.136.37.44])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357fa9f0sm37886476d6.20.2026.12.16.22.44.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:44:56 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH v4 1/4] usb: typec: qcom-pmic-typec: keep the sink attached during Hard Reset
Date: Thu, 17 Dec 2026 11:44:38 +0500
Message-ID: <20261217064441.54496-2-vladislav.poplavskiy2004@gmail.com>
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
index d433fc3..b6c3471 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
@@ -672,6 +672,8 @@ static int qcom_pmic_typec_port_start(struct pmic_typec *tcpm,
 
 	/* Set CC threshold to 1.6 Volts | tPDdebounce = 10-20ms */
 	mask = SEL_SRC_UPPER_REF | USE_TPD_FOR_EXITING_ATTACHSRC;
+	/* Use CC for detach because VBUS drops during a Hard Reset. */
+	mask |= EXIT_SNK_BASED_ON_CC;
 	ret = regmap_update_bits(pmic_typec_port->regmap,
 				 pmic_typec_port->base + TYPEC_EXIT_STATE_CFG_REG,
 				 mask, mask);
