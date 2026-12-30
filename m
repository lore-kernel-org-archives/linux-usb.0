Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627823;
	b=J9LBVJkq1V9ZLHTZLO+KDVFXwpCvdQIPdiu+xB/oZClmBSWtRcqK7u2VXripen6p86D/
	 zeThVdYOZf5WccD59Qo5Gv6x8pHRg9iqIscJN7LHmU8vWOwPfMVkncOUV6WtBTGAkxyvG
	 wlNUz2utJ60EKwZ1dD9U5gB7NNduJqN/iYwMcxpowXkijKLtC8gRhGmiT/DxsjTJQWymt
	 RNDvJ/dTi4+c1gBqkV0tukPLGLbcRSoRtWF/etFzylGtY33SY3V6Qe0OCgzB48b3fVFlg
	 4p6iWriMF4QdfOaR6Qfvjx74J0jPa6FobhxEl/AayC5FOU23pu5RMgtmrYXs85ib8PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fCn6KwSr8dvjiVJIciHlsFjNYV7svfmSMDmav0IHk7Q=;
	b=JirwsA2BRy3dPM7xuzuvstFDjFgi3zfoLrz8ZY5PijlQ4qJosRVSsP+w9MJok2uTRZjL
	 tmCjIaMbeOYYViA+1aVibsSqPgnuETZjqRdN72jT/0Dva8z0tDHQbuFx0JrSsQ7g8NYnU
	 I6cALA1TirXpA9Uji594A85gszWEtaD3eF1ZorVmtIIXkVqkUiqYqOd3Tiawj0X10PR6m
	 d/CmEWAvAbbKYlLMN8N73oQw3obAFnXQiuetXNMPN4CvTypPgAcW9NgFGH/VTHd/CXUiR
	 qlFAxwE2jkavTWDv3LVazzaB3llwiKtzMg7GPyt/eToYPHM3vK/32nhAHJSeidG2Q4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E4P0nZvN;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05327606A335
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 10:50:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05327606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E4P0nZvN
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5990c7b0cdso975174466b.3
        for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 02:50:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627821; x=1799232621; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fCn6KwSr8dvjiVJIciHlsFjNYV7svfmSMDmav0IHk7Q=;
        b=E4P0nZvNSqA1U7LrrVwOGLvVVqY5ZiHdY2oo+l4UJOsaX4EKTBRtS3N8Ic+5xmDm+Q
         dKMRTy1W5LqBWwlJ6dt75qOTQmCo1eGMo+kFgXGxPRNYbH5cedYWcvTlftQwm/qOCMv9
         GtU/CLIz454kXqkZzTUmQ0Vcrtlt/N6ORv+lY2S/aWMsDd9UbdT3ISdjUJWarbJy/jBy
         FcFxbTyizLGRTVfQzr0o6g9ZDGkR8v/Mv4znjRnmnKD/DgrzAsyU/xdhPVDgQPnSE69n
         B5PduxTnC0carf9pT8z+r2nSdXFrB3RXJmhXDNVy5db07m5d8ItAocM3g0yez8+IYHWG
         Y46A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627821; x=1799232621;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fCn6KwSr8dvjiVJIciHlsFjNYV7svfmSMDmav0IHk7Q=;
        b=BEr+RMSNwiksI8mTK3jPR7hU8nwTPa16iaO869Cuw6t8oHDsA9lRI0+0EMPxfUxGxb
         scsi2C0CkTZlppKxmJpSi9U/nHlTJwQOgo853DxK1B5kY+1sdtsNhLHFGZRZv1x19T4/
         ROhW9UZKKdhcRVYtD7JcYmxITqSC9GF2t4I9DI1vObI7eckXqpARaS6sJmD6XK2Ypl+e
         8oM+HNS07B26XA9lp20ANOlwJzSrNxqlpUx7UswRuS4i4EplVB4Azf5qApSfGL9udlr5
         Lnv37Zrb/lTHcydTUi/dpds4qYIDwLFnzbVJ2vBw0Y0VENyPpqiJbC9fpNtBSaLO9U1A
         jzsA==
X-Forwarded-Encrypted: i=1; AL+hErEb5J2uQYmnJwk2WeyJj0VpDiJhD2KHBpTPCv/IW/yu432UeC05LTdonp4lSA1qkwfO8ZILMGFdtT0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGTXK7OfPvhFzmgCyvuaoLOdQFv94Hr5+rL7is14OVatn9KJT8
	+SyIb3AjKEHTJc92bMYwHq9XRtkSAebTQGdsfcT+HwmFsVAbEjv4oo35
X-Gm-Gg: AZFdTZd0PnUw6s8JDExNsG9TCHy0H49PFFSTRec/meZxVty1D5xD4DbWMfOoBgHEcxs
	ZoHIxTvNXUZeM+Awj3lPmfOzNWsJ9y23tSdjyvtL2UYiuLTSHDsd4x12AK14+1X8FHmRTBshJAF
	/YDSsdNCeCM+HIIeVFfQclXSioq7BXL2TT6dJvAmY4V+NjFuTw0i619nh9fOCmc20lEJIqlzSMY
	SnjVTgU5SXEpJs+XBMfPxp9sZz1w7bhCWd47M6BakUjAy20Cpp5fWIIgbZEIYlBFWNA9Yaz+y/c
	M8428w20jP/1YTEPFPI+ZYl5v4H9XyB4yDFFpG+ZVERz4BmM231/d2NGLDqrM3S2CtF8+Uwfaht
	mv5wC/NUGZ3PIxuHiargdDLQa7dt3zyz1Ok31v6eYBw8e072S+sDI+EOv8X3EDNwPLmAlc2a1Ux
	L+s4QiJJpxUwpYO0CchF8z0PahFt0TLijcjyKC3PxaiTvFkB67dnwpMJ/GqprBm1TDz8JqW3nGD
	pnPFWWaHwsOGOav4oNEPoJ86o62dzXVaM4ezM+98JGmXoaAwVmgSTBvF74ou2SDAgl/OHW/imf0
	qfkEatzSJPdUVIiFXrdQYG6HMIRbaPw+sQk3Ktbyu16KYLPpxz7svK2K2I1rIVrDeEPH9WR20zr
	sM51omSM=
X-Received: by 2002:a17:907:96a7:b0:c59:8e91:1044 with SMTP id a640c23a62f3a-c59ea937379mr1580453766b.38.1798627821327;
        Wed, 30 Dec 2026 02:50:21 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f33absm948806966b.37.2026.12.30.02.50.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:50:21 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Rakesh Kota <rakesh.kota@oss.qualcomm.com>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH v6 4/6] usb: typec: qcom-pmic-typec: pdphy: fix the Hard Reset frame type
Date: Wed, 30 Dec 2026 15:49:58 +0500
Message-ID: <20261230120000.62001-5-vladislav.poplavskiy2004@gmail.com>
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
-- 
2.50.1
