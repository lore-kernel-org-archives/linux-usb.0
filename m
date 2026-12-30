Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627819;
	b=qxcQf7H8kOVdnHSnekT422nRToy+4O5TosH0FOo75d16Lm2jWS8YbCFXtV/jw/okEOm7
	 NGxqLrLI9vGqx9hoiAhKhApAqV4Yt4ytzLSnkdBlB5Y8e6fQ8qZVl8LPihvgHf/jGiKrz
	 tC8kZyP00H+PzsOl1u+oSgF9OOJFvCe2FXtic9Gd1sTyW7xC2VW8IL/3dyr7RHPMU4jtO
	 v19uCccffaKWPLL/jz1MU1PI7w72jn+wRyNKa8HWg4dssQXicurq+LWUJnyYuvP3lM3kb
	 zEYEXUSBHVd3/4D1LPCxfiCaOChLx4jJDNxUbsrenUQ8Yeus2EvdCOXlFEE2OX6cQZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SUeAnHy3v7F3F7Apy9zOGZUu4ktXwXAuhpoyCSIgw7Y=;
	b=PifoVNHKSjRBn5RaInwr0BXBbCtd3WS2b+RqNSxDqhAHIAiVadHO8cabFBmrIWUH9iB9
	 ks2B98+WhUB1dtXJ9R02IQs5p35FZFMEQx9UvLr4/aCuF0J40pky7r6AINdUbvfr5PbMe
	 1s6Ar8xGhF7cm2tjWuhwlzuJs7lKoRjGcB4KBYxQkc52q/vjH4dJk4F4ATHkVcBb7zYxL
	 YdnkOdNG9+uN4uh6mV1IXV2vayqzrn+Ui9t4j0T05gSloqcMDOx3bmIUr5tItxK3FYqnv
	 GVnVIDvzEMV+/KEEzhIsx3VDUUM0VOU+mhAWhDAkF/7LrDcavQ9eWSVgzHJvzb5z2dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rUCtnfNs;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA8DF606A682
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 10:50:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA8DF606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rUCtnfNs
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5690bc00e9so1200821366b.3
        for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 02:50:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627817; x=1799232617; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SUeAnHy3v7F3F7Apy9zOGZUu4ktXwXAuhpoyCSIgw7Y=;
        b=rUCtnfNsX8KUpoORF72eWWY4tWN99mOiG0JvAalp3thX62WgoBsNgIEjrNkzDqYMNp
         yaBnMngeElSV0SkjO0fbZB2hPCT177TdybShRCrKrXTL0pJQ8UFZz5JYGq4oA9eb1RRc
         XGAjrk/mvhZ3xaLNpVU87gDBc+rj2D6hTPiyzPBAQAh77vir57lVfvEH/z+irFdKUsxe
         MFBZbA3vQladn/csqf5D/xkLmlQ9z3VJvLjJ8BKa9Z+XyQ+3VHNW4nRXaKiOug5NetxX
         KIb6Rn+Q/GZEMHXCZ2kLOGOMZM3sejPVlqW/70/qFc9lX2U3OU2eXDErYvm0HX4XRVpP
         kamQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627817; x=1799232617;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SUeAnHy3v7F3F7Apy9zOGZUu4ktXwXAuhpoyCSIgw7Y=;
        b=AkLCxERQsvIQ96PLwlahRHi3q4ufY4dZrCmwIMFSnGyNieFLkTfp9Qo+6kpPNPGZZT
         9jDpMZn8jjNJSpi5XOdLaTQyucheW0tQFY8TFB6yfBfw8WP3lxJ9dmKwYmhJyfvHpB5K
         3NdzUbDggV3zdTQo6ZMjOLAfX8sPlV96xeCoGksexsA3vsBr+384Eg/iQJjtLtSPET1+
         QMRO1kZFmqa2On+2UZcUIM8IPe0AHLexQkPjM17HdfwRI9WdkFjkvTqQhVoD+4bFC1GZ
         7ai6760pTF59cq4KKHuOpqMc8pGQ4xxUrRajOpt7qWnU3A4/UUMcwMUEjjFJYdCXXq9w
         Q2vg==
X-Forwarded-Encrypted: i=1; AL+hErFjHSW5x/bmgr1WjHq+ubSlAWdumf7mF8l4pRgdSxOHuWyeCpCcxBrMOjtFm75n78P+Kt4XEorJGTk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfBMhQUIYlW7rxmDRK60sIopGmsPzY2Gx9xzzYpPIxx1oDwo4H
	/aH8wXcaEDZiAoCppQXFK23TB8WiK4PBHfmohzadWtz0Nefg0Gpr+AO5
X-Gm-Gg: AZFdTZfIVUBM11fTT498CLFEjBRy6vnmAB1qk+NvdTul30HfsLlVK7ToO4PjBxe36B5
	03u6ovERj623fNv/QewzBVX+1TujRQa0+jgtgKGZezgSjBzNxIep56wadYDOad1qAa6sQR2QNQJ
	vBO7/XXUqFW3Yf/5h5WnpJG0v2sy0iLa5gKbBzqpqxL/7nX4dddZ1b4vg+qZAGZdaQ/Gcw4gF33
	xjvpS2gAQC2u+wEg2eBnoZgnrrtI7tgJmsQyAnqINY03/VGvRHPJ94Poat8Vwdj1e+SXznxYGIe
	PEaasKVnEeBNyQN43zwS91R2pKlxsx7avHLL/Gz+ZGKuaPtwaS+i/v1hE1S/oN44z/Psjka7TsX
	N2Kd3lD5X+kGdvRq+Y/AZv+7CvblXEhnViGNj/xW7CfzSMBwRds8Mc2dTiZxxEXc0f/P90wqmPH
	L48VutuZ48D6oA1NndZH0W0hOVTZuYH3beP9jZAgm9k4AN1r9e4yhM9cTqY450T7TN0/iC/pznR
	7EoV/DZtjKmFJ7axiZR3jKDAZjNDNIWZvINhfqYGEnenJ+hKX44Bb+yJQxsCw5yJRRY5YuRBJ2a
	si4smLX+8Id3OqghEFCoDqX9Y+7aDbFWUWtwo6y/ESYSkT7zw6Vm0a5upqx/o4h05Eh4Yw1V0E2
	ejXYRkOk=
X-Received: by 2002:a17:907:7b9d:b0:c55:fcb3:abd0 with SMTP id a640c23a62f3a-c59ea7f8d0dmr1580900566b.27.1798627817095;
        Wed, 30 Dec 2026 02:50:17 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376ddsm939997266b.55.2026.12.30.02.50.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:50:16 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Rakesh Kota <rakesh.kota@oss.qualcomm.com>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH v6 3/6] usb: typec: qcom-pmic-typec: keep the sink attached during Hard Reset
Date: Wed, 30 Dec 2026 15:49:57 +0500
Message-ID: <20261230120000.62001-4-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261230120000.62001-1-vladislav.poplavskiy2004@gmail.com>
References: <20261230120000.62001-1-vladislav.poplavskiy2004@gmail.com>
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
-- 
2.50.1
