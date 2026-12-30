Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627831;
	b=eL6DOtUhZVsEeKsf5p9vuMnlF8tZhhDEb3as16S12aSHoaCVxPAPV+c7vKvbS0L8Xio7
	 oOu5+/Xxx6l7zgnmQlbDNYmaeksO1+OO0W9/AKM4ryVbt6EQZ+CTchuRL935MqfnrNt9t
	 7yBOipxgsx6arC67zMsclJokEQXBJaOFifYn5IlyiQJfjY1yXJXUC9lJShH7gVxGoZ+hw
	 oZncF/jXfeNwzg3fe6z0rp+pvlwgb8HIHT/k9gNBagyEWaXkN/1hUzkx61ACWSZr2cx+9
	 uO4Iziz7T6c3JOUiqrW01CuBwtA9UWz/bWvfV1aMI0qWnhnW1WAY8PStNso/DBT/tBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DMNFZUExbGvQqeqZgLqcF9Fq68VYi8Zji6AgSySYWEQ=;
	b=idv2skN/Z5WHorS9e1lulzm4HJjCLiQ733hnWWfHcgG1fFW16FL5Xupc1CgyHPShKzWx
	 iJHQdP8J7JF6p7SsfbUWlmXfaifOhZDKAT04QIqpl3KeABHpZjOtT29Ymmgz8wJxCOC9/
	 77zWRf9CHa3Pe3cWn252dfv9xjItX/hrgUctTcZnubGHpMQ3y6GcKSvYwFJWf8qw8LDMe
	 ncw7kTCfd0GfaLls2KYHZcyZP5DLtW8RTlKZa25QZwHMPdOYfz3GGF2gQEfz3hmR9/lO+
	 L52J1ZAngVm3DHGTRPrICGG7eouUiFqS9Oq36mD87WMhvuY58bioK2BS92uCGQsmWKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VFwTr0Xv;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02C3E606A31F
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 10:50:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02C3E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VFwTr0Xv
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c4d28f75d62so897924966b.0
        for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 02:50:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627829; x=1799232629; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DMNFZUExbGvQqeqZgLqcF9Fq68VYi8Zji6AgSySYWEQ=;
        b=VFwTr0XvY8LTnWA8VeoAllO17vB5XBrtX92/TzPZ2M3NZj7XwHqkp1FrkDQPsdLO5e
         Dbr/l0R8FeadfMNNtZw/M81Jc0GupBdbtZUHyzLtVYaO/V37H8DJiZxv8nwNLv81dW1t
         qcnz1cyBQSujj8od/9xBL64JdDxT+eCDJGCWyJYzorfPcTj9HkJrF46mlWUgs27kJatQ
         V83NSxObqL9eKV7GIL3WBd/C/zqIKjdVlaffR/GBYJBy1WDDHTN9UVRcShd/IMB6Ots+
         QL20+mXQsi0HWgzwAk1iEr8wJWqUSk2C2xBuaRWowSHAU3jjXPF0iF/m+ZBB+0IgXb0r
         O/5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627829; x=1799232629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DMNFZUExbGvQqeqZgLqcF9Fq68VYi8Zji6AgSySYWEQ=;
        b=aVtOXbpycDyBKtZ98KXoPpDMCJiCHQ8lm4uqbDeeswrRgGnd+Kv47jUGRugYMuCPBp
         Wuot4Mabcg0tD+hU6WIs0wM08s0IJfjc6e6DKQTS3Fk6ioVvsoH7n3CReRKCGLb6ht+L
         HoIMq6R5Uj+9z9uCqqWu2YsH9Sy9dbHFk5sHJarbU2eSBIe1jDUGNR6CfZ57Bzz5AX4v
         0UovTHaDYl7w8WA7gKDoq3wp1j2q7XGD0sEHzM64fqDBMkEGNxta/1f+1c4QtkbLPK5R
         GQUFoRjCCKOoPteMcXJ7N4KT5LjmM/2dfbq9UZ8JxZvV9iOnbVI6Mhf0zvkfJHvVQ7xD
         CddQ==
X-Forwarded-Encrypted: i=1; AL+hErENkfEvlbz4J50cPf3mmpt/UFyRSh6uLdAkJeSEyfgV4vcv8K2AAXmavXLvWXuoDfRo08hlz4ntVng=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOXSOzRU+e1ZOKen/d3F+ttxNkbKbGAbH8OSH9dPCF0GcPewea
	NqdyLFY37sTOS8NLCvr6nZCSZRQ15TqGxTI5dG+rzz4zD8FZ8PeXMaGG
X-Gm-Gg: AZFdTZcWZLtMB+mzoNtTWjnSycz6vakdIyyC9IFOQHac+USIdDxAhr0PcnMiYxUUwW/
	d9UP+M5pJfH2jAGf5elaoM4lxiiD5gaFS4GwqnlakRLKFT9yPLZKktIcELO1sHjsoErubiQop5a
	+1YlklTkaHO4jPNPWPUqjPjIWKFBFkeDmXwV/TN9xSgNn33yMJoLVQpu0XHIJIAmALmqJ/k2LRO
	Is650WAhMyChrzRtkpe7y6/tPbIU4u1+Q5cYHOw0GB12Vn0Wu5JLKxngHsHooAzK6cfDsegI5MB
	PAKARXmdLMgDtVExxZ3eiy2BfNiYpHbfUWg07FMsLTSnBfXGYxoNIJScxAZGJCcKTZEoJpSVs5r
	QIESoTugim+TsJbiQ2wo8NiugGoTzBH4DB9JpMwUJA2l6B/kI8vljRCTJFz5Gnykg+sCAbpZPOr
	cZkTehLTY62CxTfNrG1STzQgdHZ3fJlRgOwbo0IFT75ikNK0GY/uTFutIbcNLn9OjHJ87kJjGNB
	YbdKyiGDPRd+GyzBH7mRJgGdzLEK6qqw/ltW4cx4w5pMlVmB249QUOgwpy6uq76cKVaR7B8Jm9/
	+XJbhVQoYn1t0PFRocRZaXdBfWfA/WSsmajQStjBEeVps3PWqPEgmZfjrS+1xemmE4oH/T0X8Ji
	o60ehnQ==
X-Received: by 2002:a17:907:3f1b:b0:c55:9597:ce0 with SMTP id a640c23a62f3a-c59ea7ef535mr1582163166b.12.1798627829357;
        Wed, 30 Dec 2026 02:50:29 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm982190266b.1.2026.12.30.02.50.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:50:28 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Rakesh Kota <rakesh.kota@oss.qualcomm.com>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH v6 6/6] usb: typec: qcom-pmic-typec: pdphy: turn the PHY off with RX
Date: Wed, 30 Dec 2026 15:50:00 +0500
Message-ID: <20261230120000.62001-7-vladislav.poplavskiy2004@gmail.com>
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

After a Hard Reset the PM8150B can miss the source capabilities and
leave a Xiaomi Pad 6 at 5 V. The PHY raises neither msg-rx nor
msg-rx-discarded.

The driver enables the PHY once at probe and keeps it running. The
downstream driver closes and reopens it for every PD session.

Disable the PHY when TCPM turns RX off and enable it when TCPM turns RX
on. TCPM turns RX off for a Hard Reset, so the next session starts with
a fresh PHY. As a sink, TCPM enables RX again after a Soft Reset without
turning it off first, so the PHY keeps running.

Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
---
 .../typec/tcpm/qcom/qcom_pmic_typec_pdphy.c   | 52 ++++++++-----------
 1 file changed, 21 insertions(+), 31 deletions(-)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
index 07eedf2..d63e0fc 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
@@ -404,25 +404,6 @@ static irqreturn_t qcom_pmic_typec_pdphy_isr(int irq, void *dev_id)
 	return IRQ_HANDLED;
 }
 
-static int qcom_pmic_typec_pdphy_set_pd_rx(struct tcpc_dev *tcpc, bool on)
-{
-	struct pmic_typec *tcpm = tcpc_to_tcpm(tcpc);
-	struct pmic_typec_pdphy *pmic_typec_pdphy = tcpm->pmic_typec_pdphy;
-	unsigned long flags;
-	int ret;
-
-	spin_lock_irqsave(&pmic_typec_pdphy->lock, flags);
-
-	ret = regmap_write(pmic_typec_pdphy->regmap,
-			   pmic_typec_pdphy->base + USB_PDPHY_RX_ACKNOWLEDGE_REG, !on);
-
-	spin_unlock_irqrestore(&pmic_typec_pdphy->lock, flags);
-
-	dev_dbg(pmic_typec_pdphy->dev, "set_pd_rx: %s\n", str_on_off(on));
-
-	return ret;
-}
-
 static int qcom_pmic_typec_pdphy_set_roles(struct tcpc_dev *tcpc, bool attached,
 					   enum typec_role power_role,
 					   enum typec_data_role data_role)
@@ -462,14 +443,14 @@ static int qcom_pmic_typec_pdphy_enable(struct pmic_typec_pdphy *pmic_typec_pdph
 	if (ret)
 		goto done;
 
-	ret = regmap_write(pmic_typec_pdphy->regmap,
-			   pmic_typec_pdphy->base + USB_PDPHY_EN_CONTROL_REG, 0);
+	ret = regmap_update_bits(pmic_typec_pdphy->regmap,
+				 pmic_typec_pdphy->base + USB_PDPHY_EN_CONTROL_REG,
+				 CONTROL_ENABLE, CONTROL_ENABLE);
 	if (ret)
 		goto done;
 
 	ret = regmap_write(pmic_typec_pdphy->regmap,
-			   pmic_typec_pdphy->base + USB_PDPHY_EN_CONTROL_REG,
-			   CONTROL_ENABLE);
+			   pmic_typec_pdphy->base + USB_PDPHY_RX_ACKNOWLEDGE_REG, 0);
 	if (ret)
 		goto done;
 
@@ -493,17 +474,25 @@ static int qcom_pmic_typec_pdphy_disable(struct pmic_typec_pdphy *pmic_typec_pdp
 	return ret;
 }
 
-static int pmic_typec_pdphy_reset(struct pmic_typec_pdphy *pmic_typec_pdphy)
+static int qcom_pmic_typec_pdphy_set_pd_rx(struct tcpc_dev *tcpc, bool on)
 {
+	struct pmic_typec *tcpm = tcpc_to_tcpm(tcpc);
+	struct pmic_typec_pdphy *pmic_typec_pdphy = tcpm->pmic_typec_pdphy;
+	unsigned long flags;
 	int ret;
 
-	ret = qcom_pmic_typec_pdphy_disable(pmic_typec_pdphy);
-	if (ret)
-		goto done;
+	spin_lock_irqsave(&pmic_typec_pdphy->lock, flags);
+
+	/* TCPM can repeat "on" after a Soft Reset. That leaves the PHY running. */
+	if (on)
+		ret = qcom_pmic_typec_pdphy_enable(pmic_typec_pdphy);
+	else
+		ret = qcom_pmic_typec_pdphy_disable(pmic_typec_pdphy);
+
+	spin_unlock_irqrestore(&pmic_typec_pdphy->lock, flags);
+
+	dev_dbg(pmic_typec_pdphy->dev, "set_pd_rx: %s\n", str_on_off(on));
 
-	usleep_range(400, 500);
-	ret = qcom_pmic_typec_pdphy_enable(pmic_typec_pdphy);
-done:
 	return ret;
 }
 
@@ -520,7 +509,8 @@ static int qcom_pmic_typec_pdphy_start(struct pmic_typec *tcpm,
 
 	pmic_typec_pdphy->tcpm_port = tcpm_port;
 
-	ret = pmic_typec_pdphy_reset(pmic_typec_pdphy);
+	/* set_pd_rx() enables the PHY for each PD session. */
+	ret = qcom_pmic_typec_pdphy_disable(pmic_typec_pdphy);
 	if (ret)
 		goto err_disable_vdd_pdhy;
 
-- 
2.50.1
