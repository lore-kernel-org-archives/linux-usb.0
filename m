Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797074426;
	b=jGKeJZEj7uPuumGZHHrxOtgRNnxsvo/qGrp87mWmqW9hBziOPReGe7i8vTNwZyelk0Tp
	 GYsVd/O+1rh1wzOMNKrd7VmLghTrlsBJMQnENuDc0Y1x3LxfU+XfYWahypDaGcqex1nir
	 JskLyG2qgSLVOfWGAC3cI1C9aiatOuLMaqE/ZJ45j4CGUfkkm8/WQ5U1BkSEmBodoxTaa
	 cu5HOUyzaj05iLuKiU669tLtMFki7wZ00v2vxsc8t8yaFu1vEAnQd/Wpk9sx1ZhUoiqwY
	 dm1MspCJMkCqktQufQwEJSX7Vp43EwOvfmmLh1d691GHdMPFT7tbawx6ypVWubhBrBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:In-Reply-To:References:From:Date:Subject:To:Cc;
	bh=G5yVCNmWFLhgvwkLQzQcEIz7zeDYYnboIZYr9TebFXg=;
	b=RZcRrKIuDLfZ+XorGOd+Dl6jlp+2K4umkBL2oWb7vL2+YzdtnnRauwYrewb5YK9LSgCI
	 SUBHe8Oj9HcQ9SfJjVInuvC6Cm52DgYnvEXclot729nZTWPlb5DPdnLi1noP8+ct+TtlY
	 /b6vyH553LpZAbEJyWPINEJZKWozGDeHQI5LrNNEMf0smzRa0/psfJYWaR6JtHF8XyQ0w
	 wzvmQDdjizTanM6kLYa6VVQeFp0/NioH9nx5rOIgdujVJUnTy6uvErijyg2Zjb85NzVtL
	 3bTsE3N6NRNfCA771STbP7pHc8SG5MvzXzRXx438Gl5VsZGs/WWpk4Hjwj1oXx0xyGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XpKH+0tC;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BDCD606A31D
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 11:20:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BDCD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XpKH+0tC
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so1394238a12.0
        for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 03:20:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797074426; x=1797679226; darn=vger.kernel.org;
        h=cc:to:subject:date:from:references:in-reply-to:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=G5yVCNmWFLhgvwkLQzQcEIz7zeDYYnboIZYr9TebFXg=;
        b=XpKH+0tCCR53szXsmGew/AhT+7Lsd/wrbk3MkXgg/Iq/JF6UiTgPZYZT2My2OwcMkv
         l0wf1BYgSI43ESeemE/nAEAIYo4fj9NOLTSmQ2VyPXxCE40FSsYyk6ss3l5LBUxVm/65
         P5OPl0RbqNCFk6MRuiVVdsLZhEWzRkb4+QiNnxTvRnpVs6/QYQ86f6jjRD8UP6wn9d5q
         4Z4/ndQT8DhWjn2oqu7epMC/DCBYAFrO1Qmp8gkNwfo3klO6n97A/4RIfqWziDB1FHnf
         wqSjBYxNRnihGn9FeBPQHPnYAXm23+U2j2HnDbYGJEHLlEBPPRh+JNIhI8mUC11VKrgH
         X+3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797074426; x=1797679226;
        h=cc:to:subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G5yVCNmWFLhgvwkLQzQcEIz7zeDYYnboIZYr9TebFXg=;
        b=vAWioM01Q2UKcfxAgnKQznRbtuTSoDkcWrgxEN7UFtexSeDzL6JKWqra6jA3ahqnte
         xZR9cDfCNvk3lSBe9yDt9OnNj4nxbP+NJaIN0XLafEXmaU3GvDhFmP1oM1I+YN9gZF16
         8Z62Jzc6/CL4attU6wlkv/YpVs2Fj/n3/6IBH2TsjrAIQOax/9nNIfujOwQdcQgOG/VH
         UDVTX1NSXVFb1BSTWeLC4INP5F2pqbDnpTMgzWd30HeUduQwEmagcXn75QbwVT3f1dZi
         ISuULwlJf0PObzXrZI4iDzx/dLksqZf1nWozM00yMIqe7gKRW9zIRhNtwq+axhx4dIsU
         pWQw==
X-Forwarded-Encrypted: i=1; AL+hErFglWxLRB+de/JLW7NF1NTN0nmh3IPdGbnmosC38feSR/rcOUpq8a1gnAR4qsNleElrZAw+AD8wWDc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7094Jqmwc2wpHCIbZUw1ZFSPLWtCzvsvvFh0NFl5gu/l/bvD2
	PoJTZ23IqX6ynHFofMrcnhZkn4DPJdJTGj82Nkymo0ZgSxoV7rjpqP4Q
X-Gm-Gg: AZFdTZel+MiKDA4iZmZGnd4L3hV3gHQQ1QlpWUZNHWZMzjeK34cl7+xhrwu4nScNPde
	/UXO0DW4NgCcReKB0DJK/v6ah/ImGcrUYIan8UOdalEso79EKkTPKADDpQmyih/TKs+0zAPq99H
	lKupyIH/z4oT+53q4mrdzOFyvKaKkmr68xlULNL/L8k6CJbk8fK2Wo/Je+vY375woZL+0OYSNjR
	0gTxfE0y4DV86yUOsZkoQ9fLw+aqjL/TOzWZuKNPyMOjWap9iJnrvcp1Hy8gzz4qmGf28mHYvHl
	1SvLyi+Xmj8+WSbZUBBXn/xaht9E/abzLogGyS7qVMUnF6ZC6RHcbqrjEjBL27+wBAApDl9d16z
	8+uIPpR1axM6uzN17d/U+JPN9KY4UvMQg22sxHvpdlmIs+UvhW00rSLVUCrj5JYMPsI63P7fVqs
	Xf6IKON7YyJl13xiDIe0mzM/Qy/Sjez9vLztn24U7zqwpBHxTPY6mcJ4kCYSaJmjYSuidFINjzI
	swLplqDopJIxuJ3jJ8Z1jzZDe3qEtwI1sBBuWTc2hwzjVqnozl5yYVVIGbVM00EkMyIF3fL/iDG
	HHjCcKjlDnZO046Smd60M/6ifWCAJdeH7x6UXtJFRsFhRvf0OXycCTgM1dbC57mjoVISe8YpW6u
	eAieo
X-Received: by 2002:a17:90b:3ccf:b0:3ad:5c64:c7a0 with SMTP id 98e67ed59e1d1-3b8e9fe8967mr411756a91.38.1797074425910;
        Sat, 12 Dec 2026 03:20:25 -0800 (PST)
Received: from [127.0.0.1] ([178.95.1.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4c2b03sm8296528a91.8.2026.12.12.03.20.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:20:25 -0800 (PST)
Message-ID: <cc2eb0c8ead0dfcdc0738d05f618fa4cf3375b7c.1796989190.git.vladislav.poplavskiy2004@gmail.com>
In-Reply-To: <cover.1796989190.git.vladislav.poplavskiy2004@gmail.com>
References: <cover.1796989190.git.vladislav.poplavskiy2004@gmail.com>
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
Date: Sat, 12 Dec 2026 16:19:30 +0500
Subject: [PATCH v2 2/4] usb: typec: qcom-pmic-typec: pdphy: send Hard Reset as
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
