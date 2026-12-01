Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115052;
	b=XfGQWdu8FvA2+D9xCjscwuk+8paDESIZ7XEAJ8VoGltHye5rLCJEadC+wEpxLlW7+2xb
	 H/QViBt2FoIC/Zug3wu4WN3rxY7cn7xRm7lG9lH6kQjp2UrAw1Obi3/k6Fdr6I8C2WbTf
	 coWSQJBF0UX2abDpMS4lDqvb6bd4qIZQ7lPnYsCtdzEwDxT0V4zXitXEB/kHa7YGCdv79
	 wjKcgFlI+j9kbFdTo4dlRLaNp2iep3pnaCMIqEjsfX5Oc7uK6+D8rYEOy4aBlVPtWrCwW
	 o7BUnwYZqQPK1l4bMCJwjIoVDdQiSSyk99QIRVQN56b6aWmpB6+lSBGfJ3CHgUCSPXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=tNR6naJZt+YzRr0FtGlZdIWIuYvx7/H+4PN3kgDMlIE=;
	b=ruAC4BXncOH7zseA1akzEcW6+PfZoSHrXaFI0sqizrsi2aGJDnkvRBNkW/wNXOPy2ifI
	 1aUjGzmFzJqQwVhz/lUKvydbnUBDhoKgUA+FhNq8UkG6A5D/4n27xQ/cQokNK0514FlOV
	 fMcVv5TQ7keoM+vkEJ7ZCdkz/8Jj2awf/rv7DMyOoKGvdCfZfeV95gYkfQcmhRUvfbIMl
	 /b/DdLOm3G4V54AIZ/mGbi3lf20MSq5UHFLzX5iEJQWCxiBL/sYEG82d/vNrVrh+K1VuA
	 54y9rTdIuC6/NtozHFAGNsC9lH3bljDh1CJSHBUJGNU+8UR11afFcrOozOamIXE7lmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NZxcycbC;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B1FA606A33A
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 08:50:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B1FA606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NZxcycbC
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so97219475e9.0
        for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 00:50:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796115051; x=1796719851; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tNR6naJZt+YzRr0FtGlZdIWIuYvx7/H+4PN3kgDMlIE=;
        b=NZxcycbCxLJYC/QIjTlXr00iEn04Fkuig5C+xKKQ+XyAxyrJCcZGWev8lDcfAOSP8i
         dRfkTvs8h/AxcB5ai8k71Qpo27m3unld3Z4m1fNw3wpqSwXDYCzBYFrOrGb9hxfN2/VO
         cHLfT5Q9BrK2j3O6PplwSzZHn93oW8cDF35jOEM0DOQh+xppx9FmGAqa3t6k5+mzZhRe
         k1vq6Q0VogSYW4QAeOksWwH8/KzsNgFeVnV+bfHESao+Cv9bPuiG2ppxr9jSz9glLMej
         1yiZzIGYJLvW7/xQJym4/4gbIstC5WyS13W5He8cLaU+z4Rz6XsnKkXhKgwEB9SUjFC5
         5j0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796115051; x=1796719851;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tNR6naJZt+YzRr0FtGlZdIWIuYvx7/H+4PN3kgDMlIE=;
        b=lqS6z1BhgAupFvX05+oBw8PrYUDpwZVSpPqLi/fDqs0pLzEjcPZ8R6UoKoWAQvJLbL
         N4iy8ds4/Duwmll41niV8Mk13p3p1TtcZnIp3Xu6dJmhRet/MC495EGfxKuqJjevy44t
         3RXSd5OpyZquS4cyHcrevU2+WkX4SXqITWuEaznYvomP0cxTYq+Ud00FGIOi6l+xgxp+
         NFoT0QIN30Pp21jEsBVrouVdh5Mt7LaZon0HV4z+FOCFX/GMC6Xcit4aOjFJ88pCEYx0
         XelhQP7CWrnPMLkMlHGo1q3I73ShlE5jrs8njKF5wCB3y2QHQV4Ds66e8Zlq5I7fXL58
         pQ3g==
X-Forwarded-Encrypted: i=1; AL+hErHoCfmm/0Dig9qjZdZD4FPLc8aTfGD20jzRP3enCeNoUWPSwXdQPMIjC4c5f41M+XrQkxSwBCeGS18=@vger.kernel.org
X-Gm-Message-State: APuU4Z9wkHCyCJsMmxYmwQvhsYqu3vLdLKiuWvUgEKTY4YYWmmUvx8sH
	DR9SXhNZ+3GLHuIu1zJVnZ09rgUAGidO6cqQqzj9Ha/620wcowuMHgd2/XjI43VOi+g=
X-Gm-Gg: AZFdTZeOZBKT/a+ijp/FtJvQ3ujwMNiT2wT1XRJRioBRnRpInQ/EMn/1pJ/Bg6G1e4j
	7+ifk+CZau5hpRJMnmlFGNQHmTUm9mp7QKSo2KI59NE4Gmb4AK6RTcz5guhn7o8YWQgeXiCRIxn
	MUBJPKk7fj2RVR6fUxdsWE5lnwsVVgB4vIK4RXZWd0FJ2vEnSH8scvin9Jd/1yBPsGUP1mHKZ5I
	tliMibGPJcGLvDTdcWGSJF1GXzFTcKZVFdM77RnQBiH2viehtSweg76qqcN24dYu6uZdXoQJN0X
	1kYiwvhtDPE3FSU8e9v1aD4MiUoqkvyb4y4dZip989zcQCGHygsy/04cjy2UOncURSDwCsj0XHD
	L1ZFQXXgRkJ/ycExDupMlDjdzjvsmki6fXqfrHCKbZwaa5zCB9gephCCvdgzKEg6uu/Oe6JX0/4
	Zs76jCCKZ5yYP+tgcxg+YbYhXS6j8wnX5CAjyhVX40V2rGiJjIPplYi6KfyF+Tnhk0YPgOBdTpB
	egD96Rb8b6E0WRPVXikXZpc3DeJtapo+QYOHUrMVa/AN2mnTkHx43awDhyXncVBsBJ7v/AzT4zb
	8nv5guFOI7P5MZ8rJst3g50nlajdG5QXdXge+iiphkLJmYclgSbe0YqSfLtyGflv3ifIwpk=
X-Received: by 2002:a05:600c:5303:b0:4ba:495c:2f5d with SMTP id 5b1f17b1804b1-4bb8880767amr661736875e9.9.1796115050425;
        Tue, 01 Dec 2026 00:50:50 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ca120cbee5sm2139663f8f.32.2026.12.01.00.50.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:50:50 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Tue, 01 Dec 2026 09:50:47 +0100
Subject: [PATCH v3 3/3] usb: typec: qcom-pmic-typec: detach the port on
 shutdown
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-topic-tcpm-qcom-fixes-v3-3-8dca0188915e@linaro.org>
References: <20261201-topic-tcpm-qcom-fixes-v3-0-8dca0188915e@linaro.org>
In-Reply-To: <20261201-topic-tcpm-qcom-fixes-v3-0-8dca0188915e@linaro.org>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Guenter Roeck <linux@roeck-us.net>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4746;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=y2aLDnbIWeTnGXLZlSS2yE3Udov5kwvvlSWuDOE3U58=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrDopnbJ7UTaoK/LB6aFadl1yc/ubyArm6TS7lkZRe
 sQ5a0FCJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaw6KZwAKCRB33NvayMhJ0Wg6D/
 0Q/GnzlgETz2P2+yco/NUqj77jtaetwIg8z7fP6G797kV7MYTZiOYcdfxWsqxTNjcwGt/XQxtbRWtY
 KJfjxlro34awn0QVmXqckaJOUTECQT2pFPmVH0H9m33ptkVIyhoJOYM0uttJ5fEX4EOBn8udHkmxd4
 bdc/38+BJ5CH2/NEAdkgs5SdVOBdfJ2uDmYkGovfISgMdnp1IjkKDyYCrmMUVGIlT2ptRrik5ikvK+
 0YjXilWCDF4F/f1ZMr++evW+3zhpfForj1Fc4JuaomU1a57gxHTU+qr5xsOmdzKvTA2U03b7ylbNwI
 qR0mHme60otChoyx8SdFRA1yQH41TDLldajnwmqo2TSGxd8p2t7iE3lIcgwwRq/5qegOmebji1BmC+
 5/cjord25ELJfOygUfwYjHVTiERbrdoU2qdLEEPvBlD9QZSGoUJy2mq0IFjWPGtReQtYzOfRWbvSuI
 H5ePdaQqWBNnvhrpisQ3ZgqRDpqeuOtT5ZwvSpRIjOvLUbCnouPR5UPcy9Cfw2/mp0y8rzmZjBbQeS
 tj4PGYfSZcSC6tLTxzqGQYLbiIcGpTdAhxpgtVSNpgosP2OqMbK6DY5TYuMN8DZMEg2Xzu30gH5fV0
 5rek8yc+1uKlKvKNACGWZVBQK9sab7boWAd1T4PWg1ZDj7D/zjacwF0KJZOg==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

On reboot or power off the port is left as is: a source partner keeps
the negotiated contract, possibly above 5V, and a sink partner stays
powered by the OTG boost while nothing services the port anymore.

Add a shutdown callback stopping the port and the PD PHY, unregistering
the TCPM port, which turns VBUS and VCONN off, and finally disabling the
Type-C block so the partner sees a detach. Also disable on remove.

Disabling it straight from DRP mode can trigger an over-voltage fault on
the VBUS boost, so switch it first to sink only mode for 2ms, then present
neither Rp nor Rd, so a connected partner detects a detach in a safe way.

Assisted-by: LLM
Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
Fixes: f1a27f081c1f ("usb: typec: qcom-pmic-typec: allow different implementations for the port backend")
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c      | 12 +++++++++++
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h      |  1 +
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c | 25 +++++++++++++++++++---
 3 files changed, 35 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
index 58d1e6aae637..be7508936796 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
@@ -132,6 +132,17 @@ static void qcom_pmic_typec_remove(struct platform_device *pdev)
 	tcpm->port_stop(tcpm);
 	tcpm_unregister_port(tcpm->tcpm_port);
 	fwnode_handle_put(tcpm->tcpc.fwnode);
+	tcpm->port_disable(tcpm);
+}
+
+static void qcom_pmic_typec_shutdown(struct platform_device *pdev)
+{
+	struct pmic_typec *tcpm = platform_get_drvdata(pdev);
+
+	tcpm->pdphy_stop(tcpm);
+	tcpm->port_stop(tcpm);
+	tcpm_unregister_port(tcpm->tcpm_port);
+	tcpm->port_disable(tcpm);
 }
 
 static const struct pmic_typec_resources pm8150b_typec_res = {
@@ -158,6 +169,7 @@ static struct platform_driver qcom_pmic_typec_driver = {
 	},
 	.probe = qcom_pmic_typec_probe,
 	.remove = qcom_pmic_typec_remove,
+	.shutdown = qcom_pmic_typec_shutdown,
 };
 
 module_platform_driver(qcom_pmic_typec_driver);
diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h
index 3c75820c9187..0818582fe850 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h
@@ -20,6 +20,7 @@ struct pmic_typec {
 	int (*port_start)(struct pmic_typec *tcpm,
 			  struct tcpm_port *tcpm_port);
 	void (*port_stop)(struct pmic_typec *tcpm);
+	void (*port_disable)(struct pmic_typec *tcpm);
 };
 
 #define tcpc_to_tcpm(_tcpc_) container_of(_tcpc_, struct pmic_typec, tcpc)
diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
index 948a15b65c01..c68492d41453 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
@@ -701,6 +701,26 @@ static void qcom_pmic_typec_port_stop(struct pmic_typec *tcpm)
 	disable_delayed_work_sync(&pmic_typec_port->cc_debounce_dwork);
 }
 
+static void qcom_pmic_typec_port_disable(struct pmic_typec *tcpm)
+{
+	struct pmic_typec_port *pmic_typec_port = tcpm->pmic_typec_port;
+
+	/*
+	 * Disabling the Type-C block straight from DRP mode can trigger
+	 * a VBUS boost over-voltage fault, so go through sink only mode first.
+	 */
+	regmap_write(pmic_typec_port->regmap,
+		     pmic_typec_port->base + TYPEC_MODE_CFG_REG,
+		     EN_SNK_ONLY);
+
+	usleep_range(2000, 3000);
+
+	/* Present neither Rp nor Rd, so a connected partner detects a detach */
+	regmap_write(pmic_typec_port->regmap,
+		     pmic_typec_port->base + TYPEC_MODE_CFG_REG,
+		     TYPEC_DISABLE_CMD);
+}
+
 int qcom_pmic_typec_port_probe(struct platform_device *pdev,
 			       struct pmic_typec *tcpm,
 			       const struct pmic_typec_port_resources *res,
@@ -781,15 +801,14 @@ int qcom_pmic_typec_port_probe(struct platform_device *pdev,
 
 	tcpm->port_start = qcom_pmic_typec_port_start;
 	tcpm->port_stop = qcom_pmic_typec_port_stop;
+	tcpm->port_disable = qcom_pmic_typec_port_disable;
 
 	/*
 	 * The Type-C block may have been left attached by the bootloader,
 	 * force a detach longer than tPDDebounce so the partner and TCPM
 	 * start from a known state.
 	 */
-	regmap_write(pmic_typec_port->regmap,
-		     pmic_typec_port->base + TYPEC_MODE_CFG_REG,
-		     TYPEC_DISABLE_CMD);
+	qcom_pmic_typec_port_disable(tcpm);
 
 	msleep(200);
 

-- 
2.34.1

