Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347404;
	b=h9e3c0I3LDZvJxYJJn+roR3elET8BTQMfj7Gdh5Pb25lrNCgfISBmuAfZHZyFD021wBe
	 rBy/KwwixsGiP6DM1mLN+10tq0vb3kHTSzevSBOXMaaOSloMkwv4DBIPxBecKvYHetFb4
	 vGsYa7dPMTwx24a/rDV6N1gmeGmR/S15OT8dd1AQzjCWx0j+yP57L48CRV5KJEAxdl+zW
	 Egaz+dR/zYz1jzaYQees0Lp4Np5l49CJxbuiU5nrSNyyD8N6sNryFiMJ/px6JGXwUTLl/
	 /mAe3er+KglW9JngzVbe4/XT9zqj60dI8zqZvk39YqJPIhNcWqmB/I/ytFD+QNeQ/aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:In-Reply-To:References:From:Date:Subject:To:Cc;
	bh=QwEzi8eZPjCmuMmbH97Sd1/QvriN6VJTV4tOUEJc2iA=;
	b=rsnurVGoUh7jYT+TPE06PhFrnwZcHgmUbN+DyOWy1ei3MnoGFRYe5eAEM0MtGdJv+3PZ
	 T2MJV4qzmmG7ehzT2Shojmkk416exeaC7Skt6in5oHskWavpH7/0xWhwxwC3pPwlAmPER
	 TPtIcIAOXWhK1X/+ZzrrSXEdUZwM4RZliuExenRNA0Tyo1eNNsHZ76dvxo6Mlm2IObUjC
	 oAu/TrxFdsIVgZQY3PcDC4kNcLROc8Exx9Wqq/DIh1EUmSzOGOqf4WkX6tijzSKJn/79i
	 ZRiI2TiUdfXRGHaCLwkwXHTFYfunFnoWcBc6RqMluQVjH4GfJOmWSHBIjzzyWdZHVEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QeSxsrs3;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A244606A322
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 15:10:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A244606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QeSxsrs3
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c554563b826so174446566b.1
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 07:10:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797347403; x=1797952203; darn=vger.kernel.org;
        h=cc:to:subject:date:from:references:in-reply-to:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=QwEzi8eZPjCmuMmbH97Sd1/QvriN6VJTV4tOUEJc2iA=;
        b=QeSxsrs3Ei4B5L9PbL4p9zlp6oVzEPlh+v+KoKqSCrPyJ8chPRZPBLz8gOzXyQlJh2
         uh+/tOHtx+JsgWQQzyzbvBw5YePBpChkL3EwPOs3fYLiVpdCVAhQiEkGEek8aVnD0Cln
         HElMmM/HYQfwo5k5mPvpTUbmDS6WnxWMrnulm0PeGueWFVlKhzso0aZxmc5ko8Rvt9QW
         psxKDXPes3dSqDTDWNSjSwOY+OSPpRMZEZ4hfKUvP5R1+oaDMOoFmbXOhMliS/bPlLfi
         Nedqj9pB9tsk4S5QfdMipuSlfpS4C8jn9Vy+6Xq0cccC9ytG8tPeXuFf7Eu6yJamDcE8
         ftDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347403; x=1797952203;
        h=cc:to:subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QwEzi8eZPjCmuMmbH97Sd1/QvriN6VJTV4tOUEJc2iA=;
        b=FD7sdZMh1mBbb3MSnHHepiulN01pvGMIfrWiE+sIAAq2NTeri73ZOvKtO3AlDq7Kpi
         qzdkU4JfrV0JDTno8/097TsuaEeTDD6VFDdBI1MH4fKd8nLZ7xjJcOIpawpvSPc7AtSx
         NPoE40mmX8s2HHkagrrGKvnO0N0mdIRyYlDHKaFoDyxpHD85+31EZ3QJG7MI7F/tcQ6U
         /ullx+zN1rFImpvBzDOIyqiv9g1ij10BiDtEOcZQcRmlHE79GXrapZsKe5LQ26DUj22j
         ddPDLfbKycrgZBynzeyaiai334I4YBZZoL2io+47mnLOIFVcd5tmTEHmqlGZW1EDyaWu
         STag==
X-Forwarded-Encrypted: i=1; AL+hErFfvSlI66wvSmad7R41byZn1FvgOLGLWdNc/VCiPyGdHHT9LP0tWoTIqFR1YCLbrTj6yYnKH+yTBD8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9PGzd19Aws3Tp3bZhGvSeViJIW4oWcn71TXUOmzK11oSdhlb7b
	vfa9Y6pQn01HTbpOA7S0ijcUyKnkmluyh3x3n0W3UTYS0XT6kNJDoU9w
X-Gm-Gg: AZFdTZcix+j4hvNsCsqRgln9N6L24Df8iTtP/O1Z5qQsY/QeWO1kQ2RXSyR9Vgbtc7s
	VJlF9Dk3uHnLxfuBTysu+UAkf5MYaIuUNG21pkW1NTzWoXT6OoorgT2vliuXRL9xZZoKkNQFdDn
	DDcyF+jSVXjJ43j/ZatX1t2C80Th8QGDww+0cXSf4SviXCRHkwwVi7UBMoMl4mLoSvpcAInKBzl
	tBsrRboPDku01Q2/gSixnebwRLxDhsmKQhJzAo3iU6rqzT26koLgMWBVKu2uIptmhLEeWlp/Qip
	FvoQSY7evMtb3sobgCnYNaN0d0KHNn/jLMXIVOYG/wsR0rulaiteAON67XJ1G/KCexYDZCMDUBp
	a4uITGZbwGGfS7ScRBpbqTcgS41TlWCOi+XreuCIaq3DMCc+Clu87VOnHupp5cH5sKNeDc0hwB4
	o0WTF7DmM8XbSBWSfSX+Qyfy9TV7SjvhP/q7DJU224NLBk9QBd2ycNZbvd6ZTJhNGHh4CGpWL/B
	b9VJ14TzsMNW+FKpkQ1PiBtsgkbQZV6mouK7soxWohdbzNCYnqve9bIw1h1UuWPGCI94he61NWN
	M4KsJjiC3py9AkV1cf8FTf0Q6jMeS6RCfTdLh5JmTbHL+5aRsinf54W6YhHQyLT5Brwy
X-Received: by 2002:a17:907:b054:20b0:c3e:2224:1b86 with SMTP id a640c23a62f3a-c564b29c8ddmr168791666b.2.1797347402710;
        Tue, 15 Dec 2026 07:10:02 -0800 (PST)
Received: from [127.0.0.1] ([104.28.225.250])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56577f8989sm70724766b.14.2026.12.15.07.10.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:10:02 -0800 (PST)
Message-ID: <dedb194e606ff21520ac596c5c40e8fc29ddcd21.1797346316.git.vladislav.poplavskiy2004@gmail.com>
In-Reply-To: <cover.1797346316.git.vladislav.poplavskiy2004@gmail.com>
References: <cover.1797346316.git.vladislav.poplavskiy2004@gmail.com>
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
Date: Tue, 15 Dec 2026 20:09:47 +0500
Subject: [PATCH v3 2/4] usb: typec: qcom-pmic-typec: pdphy: send Hard Reset as
 Hard Reset
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
    Heikki Krogerus <heikki.krogerus@linux.intel.com>,
    Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
    Neil Armstrong <neil.armstrong@linaro.org>,
    linux-usb@vger.kernel.org,
    linux-arm-msm@vger.kernel.org
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

qcom_pmic_typec_pdphy_pd_transmit_signal() selects frame type 1 for both
TCPC_TX_HARD_RESET and TCPC_TX_CABLE_RESET. Frame type 1 is Cable Reset
(TX_CONTROL_FRAME_TYPE_CABLE_RESET, defined but unused); Hard Reset is
frame type 0, which is also what the downstream qpnp-pdphy driver sends.

Every Hard Reset therefore went out as a Cable Reset, which a source
ignores: when SinkWaitCapTimer expired, the sink sent two "Hard Resets",
gave up on PD and stayed at 5V. With an Apple 30W adapter on a Xiaomi
Pad 6 (PM8150B) the adapter never cycled VBUS before this change (no
vbus-change interrupt) and does after it.

Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
index 435e07659..07eedf280 100644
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
2.56.1
