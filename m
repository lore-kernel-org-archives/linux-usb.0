Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798447437;
	b=tZwZbFyvxu2MaUSM5CFghPDy2RDKdRKlNAncrcc2gqW2+47iDac3ROWOfhN/RP4UBucO
	 TXlA9jC7IPAedslny231ZiicDA7r5GTSfUrW45YYJWPgzge7fC1CTKY2b0cYtIubZCaw3
	 CwXSebj3WAznnEzuvs8URMr+Jzhb499NqSPQkbTGndWSSYxZAtPWebOUHM/0LMQ+fH37u
	 wQJJCY5DnvM1xlcQq+PoKaQxoqdLau2jm8ITrSKMKsVD0bLs6FVofWp3OWazJmYd51VBf
	 yO/J615pdco4hrsTolYKrMteEOq9mkjH3nFNW4EwEXrORAb+fjZSIJJjGzqjwQOPxYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798447437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Hv6T4KtDfhKuDccijyt0zunLNBhoyBnDlNYKOi+8e30=;
	b=tRjJoZEI0GM1R2IcbtMlEZp2/lS0D/bdck9TUoLzRf2t3ttTnvrrpjjmX0T6v78ROooB
	 mnaDW/VFkxnI77bi9dHyM7G15ciJ6krTCvBMiG6VomGMc8QsUFB4hksr8YntpkorVJOUm
	 XGm0OuXrjSVFbllHfbtxaMbfI3/7VGA0rgHOoN6JQtNuVI/pNEMZf7kyYv0OAvgN781o/
	 1Qec7+1EiZ1gNuOL8goKTOVybWLK+tCnsY0e7MWoxQTmiF5kaWJLhJynlt3y8lDBHul7/
	 WdbriXAuiqDg05L0ZeqGG3IT9vedqypYiv35gD72D4pjot2ce8z2mFQLWTyYu5QEJLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S1qhu3Fb;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58145606A31F
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 08:43:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58145606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S1qhu3Fb
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6d27e65e629so8117096a12.0
        for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 00:43:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798447436; x=1799052236; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hv6T4KtDfhKuDccijyt0zunLNBhoyBnDlNYKOi+8e30=;
        b=S1qhu3Fb1HJdBt7NWyY09+oF5YEqVXZ+/GMoUIuhDxMnchBtyeqHCW3nKutkgLAfoQ
         xIP2E1DnFLaIgfGVTWhU7+sPEC/VhlWYtz40cAqrmM9nnY7TTS7AJRH3wTYF9gKeZR8k
         le76Dy3hdStWZKNaE2djojRQLPSoMRncDuMr3JXAghf6u41eBh2VEBLstYixRM4P5Oev
         EfuQbOGN9iGLrKKpvaLuVJMugKoQGKNS8JxDRkFH26nrJpkN9zR67EgPrJXhCd+EWk5b
         GhxwCIPsUqBt0rzpVDfZefFG/i0l9spRxm38HyvaRejAkzzbnXSYlbpwAODWxftVWUSf
         7qMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798447436; x=1799052236;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hv6T4KtDfhKuDccijyt0zunLNBhoyBnDlNYKOi+8e30=;
        b=cwYjUsDkptQOCtDz9tIJFRQz6mtABCyCtbIiRZWJ4/W/r9BUM/1EINkIQP3r6g77vD
         CHOA/OSBHWwAyNXDvLgFC8++9dLlWfPpFJDzLPupE5vYzkoRNelUGRT+/fjVIcLg/hoE
         XbyI0lkfOvNY9NoLDFQCzsxJNEBEmDhCfXHH4gFigW3Sbtxw6G7hrZl1kjLewn6S2Bd8
         6zgqCeeyanfJ6UUt0/DIOl6g9Zl0XBwaTwxvpxWxrHwF4+S+K1jscWGL1Q71Af/I+TgY
         zvShBRe8MeUUcKqQ5+PxRiPAmpSFf2NCD2C1lV5DpwMTWPthtp+UXz4rSjf6X056wDzk
         P9Bg==
X-Forwarded-Encrypted: i=1; AL+hErHjEP9JQzKXEJGNa9lcANB2c3oYQFxzVuydDc4M1sW4xYniepDK3bhEB0kHvqHYlRBQpGEVTU9fz30=@vger.kernel.org
X-Gm-Message-State: AB4q+uGiyvoVR6rUUOBp69M3TOFNqUmBZcBwIb4Vqe+MM9BNN//+fQrW
	B2kJ5ATLxq74LFqfWIBT8RMxvhqb48HdlE0QLvFKgTDNhIIbKwxLPYuC
X-Gm-Gg: AZFdTZeUTGG2DQlKDZ8EtPOZF8D7fhEw8nYrI9w8cnEg37DOxwMe8qq5m2e++SLQRcv
	66SJXeTZghRxNBM05BN0J+aIDgljKaSYSbSuMDQmweo+nAC8t4Q4i9xOq0fZIcHhhktoh53huQO
	E3yffs3kI07F5ex1jSmGZ8xs+sAUu61kVIIjhYqIVtexoKio6oWGY5IJOCNhpPRqfADsw5KLkzX
	KRlfDe/FB13g/miFagiw3OqNqVV3hJ5QUibh7fz9lN2QAMIaACbbv99OahoszbeXkexkGDg+mrq
	ykCOqllRmdg7ji+QJLmthmmO24L0QUyRfIWxwQfljTmxudMv20eNM/Q8lTJ3+4MorhULmvgp+J1
	QnePQYEb36G9Ml2bL5VrTRUhO88c173rNY0X8yuiBRP232GchaKmsRz2qh9PQcNY6fWO6tUs+ee
	SJkDj0rNuxlDYb16cKB0pGTYIwJO5KXTJXg2wllASaCcmPatEYm/NALrtq4ozZDUvVIpYq3QBLb
	Y/CCpomdUwBBDTNkIeKZd+RgUDY1yFh3eZEY+Uckd+EbyUx76Q3Io0668EEfDHO7w2YhK140Faz
	730YqDW8gVXe5IZVBC9MeQVs5LDm20heVIF2XF0ESuSYXcHpURH7astLxtXK4FxTi3KGmho8XBq
	DXHfFoQ==
X-Received: by 2002:a05:6402:428f:b0:6d1:7b2c:a87e with SMTP id 4fb4d7f45d1cf-6d300084bfcmr9405209a12.16.1798447435693;
        Mon, 28 Dec 2026 00:43:55 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d15ff4d300sm6722371a12.32.2026.12.28.00.43.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 00:43:54 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH v5 3/5] usb: typec: qcom-pmic-typec: start the PD PHY before the port
Date: Mon, 28 Dec 2026 13:43:34 +0500
Message-ID: <20261228084245.50421-4-vladislav.poplavskiy2004@gmail.com>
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

probe() enables the port interrupts before it starts the PD PHY. If a
cable is already attached, TCPM can enable RX first and
qcom_pmic_typec_pdphy_start() then resets the PHY under it.

Start the PHY before enabling the port interrupts. Stop them in the
reverse order.

Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
---
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
index 58d1e6a..4aa5869 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
@@ -98,24 +98,25 @@ static int qcom_pmic_typec_probe(struct platform_device *pdev)
 		goto fwnode_remove;
 	}
 
-	ret = tcpm->port_start(tcpm, tcpm->tcpm_port);
+	/* TCPM can enable RX as soon as the port reports a CC change. */
+	ret = tcpm->pdphy_start(tcpm, tcpm->tcpm_port);
 	if (ret)
 		goto port_unregister;
 
-	ret = tcpm->pdphy_start(tcpm, tcpm->tcpm_port);
+	ret = tcpm->port_start(tcpm, tcpm->tcpm_port);
 	if (ret)
-		goto port_stop;
+		goto pdphy_stop;
 
 	ret = devm_drm_dp_hpd_bridge_add(tcpm->dev, bridge_dev);
 	if (ret)
-		goto pdphy_stop;
+		goto port_stop;
 
 	return 0;
 
-pdphy_stop:
-	tcpm->pdphy_stop(tcpm);
 port_stop:
 	tcpm->port_stop(tcpm);
+pdphy_stop:
+	tcpm->pdphy_stop(tcpm);
 port_unregister:
 	tcpm_unregister_port(tcpm->tcpm_port);
 fwnode_remove:
@@ -128,8 +129,8 @@ static void qcom_pmic_typec_remove(struct platform_device *pdev)
 {
 	struct pmic_typec *tcpm = platform_get_drvdata(pdev);
 
-	tcpm->pdphy_stop(tcpm);
 	tcpm->port_stop(tcpm);
+	tcpm->pdphy_stop(tcpm);
 	tcpm_unregister_port(tcpm->tcpm_port);
 	fwnode_handle_put(tcpm->tcpc.fwnode);
 }
