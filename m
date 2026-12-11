Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980033;
	b=LdsVYUpVXeM6JxSsZ8JZCKG3AcdVdv8p2d0oJO0k+2Sqg1IuDOCmR+bTsI+B9bzdhes7
	 q445LrY66WSfIS/LL8lIq63+FnAgkdlz6A3X4YXGB610MHrPWy/kAo+AGcDPCoGmaFUvf
	 LKbIqrVKbv3tMrzzM+wJNwYeAVW1ob7m6hxC8vdlfPwjCNYRcEIpiu40THRxW+PBkIn7/
	 KgV8Yf2hOhdTsNzSAVXeGBi2Z9culImicaMzkZhSLC4flGsD1fHFjdPbyfAVrgKumCxpc
	 N0qn+ii2tEZvxvldRhaxSdrzNCeERz3D+MXsKhP85LOHdBOOPtVYjDi1Ew0cdJLI2YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:In-Reply-To:References:From:Date:Subject:To:Cc;
	bh=G5yVCNmWFLhgvwkLQzQcEIz7zeDYYnboIZYr9TebFXg=;
	b=pjPE7vciIDV2h/HQhSadRm5OSluqRTkTtISGW27sD/sY8TyV8z2yZcZwubcgsv+oz9cv
	 uCMn7Ji+rtejJaWUaghpalxtsNj1FiNCjmSp4p6wR5/FbQRAA9lKBgKlknqQB20ZzbrsA
	 ScvHERjXs2W0gF9gJOftm7Y7HYY95TN2uVhiwjgqbNKkPP5ToB4x5dDUo5rDKhFOIawHm
	 4hw8Av7fiCUj9+gR240iO/atwI9il8LjrLNHEilnbleeIgcXjH+dly9Ra2l9Pu/l5gLHR
	 G9MeurXvIBpVP4NHL6GL/4zG0KS+DIwgtXerk4TNoUQJ9qqLiFR0ahiGAH4dX6/vLog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mq1Mb6s2;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B577606A31D
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 09:07:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B577606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mq1Mb6s2
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5235be7be9so72143766b.2
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 01:07:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796980032; x=1797584832; darn=vger.kernel.org;
        h=cc:to:subject:date:from:references:in-reply-to:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=G5yVCNmWFLhgvwkLQzQcEIz7zeDYYnboIZYr9TebFXg=;
        b=mq1Mb6s2AgmKF74qVlToKOpm+x7j48Jr4bho/3wDbGyBLme70De3wlIist4MeqBN8g
         ZIzTbsVi9uqFjrHHF76yk/ORz6CEkuUjT3qBHL97WneuLt9Aumm59x0n6iMa7evPKz9q
         OzCNMF3dzSQE5n8g3i19Uh6r5BvFK0IgMROWToJRxtMHArw9PChqs1a7GQAZSovBtAwN
         2CVA6nUo8GuC5PHNcfXA7WZJedWuwxEDV2Zt/NXhRMXfuhh4Iw6rXagwlzUU7TxiEGx9
         YQUZ+amxvOFoyNGfwVqU04+1qT03hV2zCWty6Q2J1tdWwG+xA9muFg1YR2SEDfccGo1C
         kn2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980032; x=1797584832;
        h=cc:to:subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G5yVCNmWFLhgvwkLQzQcEIz7zeDYYnboIZYr9TebFXg=;
        b=Ugv5Rt56+ZIM7XtFavuDHOvcykDW8aANWHCRzr0UuouSkDCZ1sBVkejGgD/scgfRcn
         yXPh/NpGB7FLEnDQf4uvbUg51BDVBpgC/SGaJ0W2WqYTqhkcF7TmC1uawLRIGnU84rg/
         iQWf9eN+QpjFLTHT/Fc7FVNllmFlb190keA6/p6UA9+V+IJxoNnZclCZFBI9kogzrf+s
         ILfzf6yWj8N4TVjlLWb/Km4jlHVWYQWAdi6Pb8iBKcq/l5FPtNHweL/RbRaWzyaLfCB/
         KrOHbaQfiJafD7VhkTev97T87NeePNZ8hcMvCpACwLRW17d/ZypLXFW7JIqMtICxTGPZ
         BASw==
X-Forwarded-Encrypted: i=1; AL+hErFxbuyU/1oOyz4Y+Tr0bXhe+uPWxHR5C5jzD9XfBKUdP+K1N0MANo36VnwmaB0h1Cny5f7shF8DFt0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFm4bePRvmquQSXJ4s8x5wMnpviNhxFIBg4b2vOfPhASe45aU7+
	+V6JeH4cEvJgUybLWI+zXi3tvWrewQF2/GBF/iiF0FiZWXJUDGkuft15
X-Gm-Gg: AZFdTZfV9Jie1tNqroe7N00hodaPcTAi1ILg5hCGmax5WkixXvrpa8G1R6YCVA2p3Jx
	Yt46VmSNHMKWQW/p8p8tnpOrgx6KQqoBBHau2g8GlGZlJUy9O6obnnKmQSiJCROSKUz4cUDa7zQ
	p7y7hikRWce35odOQ90u3NqEQpXDYAhzzw8XJJSVGHN0ljpbDD/aMYratjCpXklRHJxLv4ET0RU
	JmgtiP3fPlfEn3gAkrl+GhTPgYSL40X0B2G31SfViUJEtMeHDO0BnxXF0l2onYa1uRSxff8DvtR
	PCXFJsD320JIf3XrodslDfkOUpfXZ/K3OQJ0KFSWVEij6v9r6UlM+GuCAvNyr0n7NNWy1pIEd4D
	ewtfGBYtQ3FroHj9GLfBWrpi+KlCrsFhfVTtpl0+n/Cd6LEsqYENF+9jv46G3D7boCt82/jWxSB
	+6KyAWEbJqDZ5Ptmiq3O8MWVfh3ThrFMjUfIdAgfjTBOLcEFX3AGGrFN0d48Clhd9cXC4npHhSk
	aC67p00zKTKUF7ilsVWBNuWPH0wjV84+9dJsrfRqm6H+6juEuFIbillyF0SAZSuzp7HskuL7TXr
	F4SLKFHnXcxbE7T+VAdIsbD8sXHJLzWNsizvgl5bAtFQHZY2ndFHBWy9SvlF
X-Received: by 2002:a17:907:d092:b0:c50:5545:b66f with SMTP id a640c23a62f3a-c55d11558e5mr128303966b.23.1796980031621;
        Fri, 11 Dec 2026 01:07:11 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bca720sm57803866b.78.2026.12.11.01.07.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:07:11 -0800 (PST)
Message-ID: <cc2eb0c8ead0dfcdc0738d05f618fa4cf3375b7c.1796979655.git.vladislav.poplavskiy2004@gmail.com>
In-Reply-To: <cover.1796979655.git.vladislav.poplavskiy2004@gmail.com>
References: <cover.1796979655.git.vladislav.poplavskiy2004@gmail.com>
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
Date: Fri, 11 Dec 2026 09:00:45 +0000
Subject: [PATCH 2/4] usb: typec: qcom-pmic-typec: pdphy: send Hard Reset as
 Hard Reset
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, Heikki Krogerus <heikki.krogerus@linux.intel.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org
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
---
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
index 435e076..35c30b2 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
@@ -199,8 +199,9 @@ qcom_pmic_typec_pdphy_pd_transmit_signal(struct pmic_typec_pdphy *pmic_typec_pdp
 	else
 		val |= TX_CONTROL_RETRY_COUNT(3);
 
-	if (type == TCPC_TX_CABLE_RESET || type == TCPC_TX_HARD_RESET)
-		val |= TX_CONTROL_FRAME_TYPE(1);
+	/* Hard Reset is frame type 0 */
+	if (type == TCPC_TX_CABLE_RESET)
+		val |= TX_CONTROL_FRAME_TYPE_CABLE_RESET;
 
 	ret = regmap_write(pmic_typec_pdphy->regmap,
 			   pmic_typec_pdphy->base + USB_PDPHY_TX_CONTROL_REG, val);
-- 
2.56.1
