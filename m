Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845736;
	b=MTPdcQCspyd0N4lOSo2ynGu8HSTY8Ok3hWSI/rdK8FEUuCR+wEokZy8mjmGqBbW7zHEC
	 wEF45G5VRX74SrHunhHdKL03T8aQ4wkQ4beH/lJ/5SeMXdiLF7ZMEQAq6s4fML32kkDYi
	 sl55F7/2W91uDccAehjcpoqS6ZLuxuz0J+87lh3FIPmEqXyRKOR/QQSgebvO2TcruoRHr
	 vqmHTFaVG/uggICQ/XaEZ1ALV4PzotdCb3K3JdMPlTxTDlBHRW5UxMNOa+3LY0ayDNtUc
	 F0FzI1F9b40iQGY4KUbN4iuIoNTR+3+2Fhs0/BgJs6/g0wallCap3Eg2roLVImSc/8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zZA53MtPEHcj3o6BloZm+5UI+OkSwpXbe+4F2MKXQP4=;
	b=dJ08lQ8bC3scQ0lQy5PbckeePtOs0frcfIZ3eCciMuZO17ditjc7Lj18JeXFiFRNOAcb
	 n+llZptAQ7cngTFYfsxiup7MTmP7mcymgMvuSy1m/3dAdNZJeke6huqLLWIcFx92EsgV+
	 3Sh1NKL3BmVnrIf0zMH+LiVPwKcw5kUqVCqGEWqBD5hv58BM/94NyF71GT0hcM3Ha84Td
	 6q+AMLp8q1QKjx9Ok6HzhcaFLrbmY6nnWfKBWHJeqWQtjSEvGuQACmBn9sEozVSjTHViw
	 3ECW8ELWCU7wDdNOhd1fxb3WlnH8stM/5CtXaY/Zzd/qQQMKnkvr2Hk3G8PTuf+g3xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UO3tTyw1;
	arc=none smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80CAB606A69C
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 09:35:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80CAB606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UO3tTyw1
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3c052d47e9aso6923701fa.0
        for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 01:35:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797845735; x=1798450535; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zZA53MtPEHcj3o6BloZm+5UI+OkSwpXbe+4F2MKXQP4=;
        b=UO3tTyw18fU5nkWJIZtmh+QpZ3DGTpENnD04uC6aWVHkC17VEI7+vhjx/NyxbHYIk7
         j7zPHY3ST+P+Sqsx5prJ6RrF+dCA0WK8/Bnpz8AqKljGxL3xryOSUITGxaHkFkNdIij6
         4qM60L1uglvcFvPsptsdh65LwiB4vtOCzThhp6Lm7wpyBS2RiOyNg/i+5GDShH5VvsaC
         srr7Ntd68hIkNX2jYEddq1ns7gFJlkoag3hWnWF8z801HCF/f6AyJltuyc8PnfmiJJFI
         pVlcJk5068U6++PowKW3tsx22CZb+Sx+7iXjYWikEkuwajJKuqEHVsmGqXRieEcBEIaf
         QDVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845735; x=1798450535;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zZA53MtPEHcj3o6BloZm+5UI+OkSwpXbe+4F2MKXQP4=;
        b=2jQoUE8itFk/pmsv1l5dTdXQGFWBa2OnEqKmKjMpg7YORglINrLkdh8dRjZA5pUpie
         swJB+s1orIbwM2DtJK31DHwptnT+Xt1sAG8k7XlNeyJZOrc2RNY0e7myG8VZ0dcX+iOg
         wsx6m3ntGUxqD2pm2iTA/id4yvlDUA4kNixM0e3PtQ0BOSqZhMw4YxB80jUtinS7/C9b
         LUwCJOj9CyM9N3zv9b0Hvgrd8e744VX93Tb+MUTaG1zYeMyBpMckWeaM2IsYSC1iJELU
         aqXMQGs1MeGHXglYtg7+vKpfwebFq19WpZxJGokW9L14MhPxunmq1Bl7GyKuyx8ietBe
         cUJg==
X-Forwarded-Encrypted: i=1; AL+hErGsxVVLkcpXTNzni6GjEtaDV4cSH/0496eatxRGLWHm14+1ybX0aM07SjC5biqzBgEe2OifrazlsCs=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5w5uHi3kAie5CnVV01uYYr/HuGYSmIGPrKJ2lMe3Oj2Uy4DUg
	mN+N96uj5jeTxzZSsgIEF6Jq0tAt+YIa20IoKstjDy7umtNoHhre6GVc
X-Gm-Gg: AZFdTZdFnGZBFQZS9SwKBq7uh8U3B7DPupV2X6VbjI2GevPzDcqniOINsLKUdPP/QVI
	jOgttlkdF5hwZrwKBd5wvorW1YpPQmYk6W2uOCKkaDhahMF+TpGj91sk22/xEvoaJ/sF9VeaQvL
	nXvlp8GtWBkcrFx/uo7Xduj3dx/O3EAV4rrLjfi4Itn1YCImMIGf4TbYiDKsmHtyqhICrECcMK3
	IhL4vocHWF3F3Ym3WpOb66aPoBDjWJfgmQ2ROVuQK2Yv5bgrKnnwrYMRavCazdDL1bVRb7IKhYX
	Xy4oqYRe09KA7IVvgWefXJzanppaco9iby/Q7zRAQI3Mh/NN0GHbsqjsfbmnsHT8Ahe8He4wXmp
	IPJy1l+SlnfQZcOQ70mDOYLq8JemnVOQHDV2DVIztMmfYknw9hbgSbge4/b8j6zx9Qtjeh9IAOE
	yjVIWQCmAHiYO5bhHiKDRwdUeNrGyyioXHmgFN1uJ+75Tgp+d5CNQA7PdY5+LSDyEO1CREj7d9g
	5h64rVyiVvUXiSzo6lfGUvU9T0KJLBG8k2Q/QV6ZDoYAguX2negjgPpN/QEP8ao4DyJzkt/HlKI
	dGJVkv+i3/8MWwzuCdpgUGRdSwAS2j/NiFUmZ+sTbY1amaJ8kCt4dGuXUF0GnjoK2wNp6yo9hZP
	yoN/AEceFbchjr9Gl+jI7u0SsoKTWI2b4gntBkSZMF4K2rQanny6SxDNYq2QhhrpxpqKk7iWbIx
	IVCfiDm8qyzDydto8eC5JAG8eikNwxkNIvS1AcAWFYhp0/QGjBXnRl
X-Received: by 2002:a05:651c:a336:b0:3ae:7d51:5e5a with SMTP id 38308e7fff4ca-3be7e60ce34mr15145491fa.26.1797845734401;
        Mon, 21 Dec 2026 01:35:34 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm17744891fa.7.2026.12.21.01.35.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:35:34 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Alexey Minnekhanov <alexeymin@minlexx.ru>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Lee Jones <lee@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	phone-devel@vger.kernel.org,
	mfd@lists.linux.dev
Subject: [PATCH 3/3] usb: typec: qcom: gen1: Use the 20 ms hardware tCCDebounce
Date: Mon, 21 Dec 2026 11:35:20 +0200
Message-ID: <20261221093520.3310571-3-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221093520.3310571-1-gabin278@gmail.com>
References: <20260926-typec-v1-6-31adc19f32c6@ixit.cz>
 <20261221093520.3310571-1-gabin278@gmail.com>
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

The gen1 Type-C block reports an attach after 120 ms of stable CC by
default. In TryWait.SRC TCPM waits only tDRPTry (100 ms) for Rd, so a
sink is reported too late and TCPM goes back to toggling instead of
attaching.

TCPM debounces CC itself. Select the 20 ms hardware debounce, which
the downstream driver uses during power role swaps.

Signed-off-by: Andrey Derkach <gabin278@gmail.com>
---
Tested on top of RFC 06/12 on the Xiaomi Mi 9 SE (PM660), connector
with power-role "dual" and try-power-role "sink", with a bus-powered
USB-C hub (Rd only). Attach report to VBUS on:

  06/12 + 1/3          1.0 s   TryWait.SRC times out, second toggle
  + 3/3 only           0.95 s  PMIC leaves DFP mode in TryWait.SRC
  + 2/3 only           0.63 s  attach reported after tDRPTry
  + 2/3 and 3/3        0.54 s  hub reported 41 ms into TryWait.SRC

Charger hand-over behind the hub and a PC port (sink) work as before.
Not tested with a dual-role partner.

 .../usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
index 9f473175b100..8c722ae9a406 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
@@ -76,6 +76,9 @@
 #define TM_IO_DTEST4_SEL				0xe9
 #define PBS_CRUDE_SENSOR_ENABLE				0xa5
 
+#define MISC_CFG_REG					0x52
+#define  TCC_DEBOUNCE_20MS				BIT(5)
+
 /* Interrupt numbers */
 #define PMIC_TYPEC_CHANGE_IRQ				0x0
 
@@ -515,6 +518,16 @@ static int gen1_typec_port_start(struct pmic_typec *tcpm,
 	if (ret)
 		return ret;
 
+	/*
+	 * TCPM debounces CC itself. With the default 120 ms hardware
+	 * tCCDebounce, an attach in TryWait.SRC is reported after tDRPTry.
+	 */
+	ret = regmap_update_bits(port->regmap, port->base +
+				 MISC_BASE_OFFSET + MISC_CFG_REG,
+				 TCC_DEBOUNCE_20MS, TCC_DEBOUNCE_20MS);
+	if (ret)
+		return ret;
+
 	/*
 	 * GEN1 exposes a single aggregate type-c-change interrupt, the
 	 * handler re-reads TYPEC_STATUS_4 to find out what changed.
-- 
2.53.0

