Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845734;
	b=oMOfbRyA6a9tODuhkQ5wL/HqcwtUFBq2UIb9oP882akLDH/pjdmrHRztPOuw4/ekF3tN
	 6OBshTWHB0xsP5mkmcxjnwRg9zVWMSFvFDzGZpHHio1SyIHAJAULC49hudRoHKQcrZcnQ
	 rW1ZYfiBW61uPqRhv2GQJc0ItazimFlvWyDtkdbQ3UMgxi/ifK8Aod/ZMIbxDkGvFuq/9
	 2NG1r9uRJTx4MWUZkXVAP6/mxvu3e4YNJ3T44fl14kzMHQ3M3rBXJ5He8qob98DN6WHHO
	 wEpR4CLCRGT37KSCwJGQ8MQzX1kdQLb7YlcdqvaBw6PZVW6ydaaMW56oUzdV9thBFzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RvwY819Cwj3m+rfHI24hogzywyohuLLoE4K1m2icghI=;
	b=jwJI75TdEJtjxTe0VGbLgBFqnGr5v7adTo15wdtN3vmQoJQv29WLpEYM1QgikoNKQXpt
	 O/jHJDH98ebmh5R9S015NZxaDa1gNpnEQh/CgU1GgK5mEag1w9pyRu6yS3CYroJNaK2HU
	 LggPKRKQCu1t3jUPBSZrWUN8Jdo9d5vc2WMC9E/Jdr/vxSJKwrhqikH8WMJtCHzkQdZKn
	 dqeRFbx/20TZ55jBWyRC0obhZjvQsZtQ1F37BQ9dqvMfEyW30Eb8+RDMvLc6OYW+vsUU1
	 HTwWG2Bdm6KqB46ECLcjY/Jru3m8RQL5VOEYkyJO2h4/wskJpkPEZ51oXC4KT6b6wqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YLUndYoG;
	arc=none smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22FB3606A683
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 09:35:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22FB3606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YLUndYoG
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3b471f641e1so1850451fa.1
        for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 01:35:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797845732; x=1798450532; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RvwY819Cwj3m+rfHI24hogzywyohuLLoE4K1m2icghI=;
        b=YLUndYoGaTbS57bJ+TGBhiCg+gtvhAKOVHiZWS4It3Q8ISFSKW7t4MszX5az5B7joF
         6Ho77lRW3S3dEHxYuAblahRm9+0WcYSneJOl9X69iCl5GkDYGE6kSV25iK6X5uvO8Rol
         iE5XSn/bmq4kUIsqdyNEcWVcKHVkGDbNe+lAcoDAlQ88GcyZpwY76ldC/bxh3imp/H0G
         QYW4qkk+zkKgUbuk3N5pc1oBlVosJ1QRJYWm9V0cqHucvCx0VisXTb+RTH2P536SZiR4
         vUFP09VWQJfaiG3ZqoKXnCnbmrpvjM+DgLIVD60U/1HHGomHwM1em5baGyfvGdxv03Xk
         XH/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845732; x=1798450532;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RvwY819Cwj3m+rfHI24hogzywyohuLLoE4K1m2icghI=;
        b=H65GbMNHbpRV9ccZ6RZNiCcXpBCxRGqIK8QbVil/OAlv+l2fsyRc1qdB35oCfgDx0s
         WKvTezCucXlJ0Yxy1FpgZPzPQtE3otdh/EdYYCHMK2feSpJv+BFBNMsKArZlOH2zIK0G
         +MINXTHWEUyPMqkqDuKkQOQj/YhzpG1zbhWK71IYRzH0KuxDHN6sNC+Bw2j7LhzCNyeP
         7s5/WdC4rNobF7U9AI6SGsEgjI1zeH9NtT+2ebnlA5V29+4ap6PvOAj6SrqpCS80oPVf
         xf7EnlQGoJKdFdGWIdxZALu7mB0SGWxjp/d/KD69RehCRWKdDChJy4Oc3TkFvQcfbBtS
         Mjvg==
X-Forwarded-Encrypted: i=1; AL+hErF8f2spm3Ks1xD7IUfafjtug0kMugKhd1Aq/k2sGgi2GWlQLJE3ov+uwN/AIitJguzLMSvIdaDkx/o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOTmaau9AaodOVK7s5r3yri6qvhYH6J7h+RqtQ3pWTzniZJ8w4
	qqvGh5aG0A/6Utqdr4fAjqJhWQAfN+Dg6rzXGWQSZxk6R6F9zWnEUgX6
X-Gm-Gg: AZFdTZe8V6GKDnOmmt6arlQQI70iSGtl0cyJt7IghhgfbMiEv/fBtIj2X1Oa2CEFBWC
	ltsWRzlGtu+lKV1HeC9LHP6igTpSSqMDCpt46cMF9WLjH0hlYn/wErOpE8KJ39W2ISGW0J08Ldk
	5SPDYYafVwYV8cLCk2txalKzYlIysLv/ZX3zTnyRF+WYTqQa830qTKl4um11GqvVAML+SyYPzMz
	cXqtbgI+z5tA0bPXI710vzCcgKEU4tuw4i7vX0hl0F0vM1Kp6+6JcwzN9bsWAI/BAMTltcTG/nC
	Y22UtiQNw44umcUEE2SvAdzZuoO9+8qXYuLuTtX0dWt/hpaCiRWNeQYYIG5bE8/l224tKLigUdN
	x6UCcfjUn4IHf9Uu89x5bPmtlxGLg75sQoB8KbLJannRQdLUYejwhHI9IWvujnfOA5a9LYObDW5
	iJKlQto2YjaGVQ90W5fUf46vblGeIObFaVcg+JJV81qYaX1MXNpoc+ysg5KvzMD/v+mBrfGSxFT
	VxTybf55+PMXV1bH1VDr98LGcxs7HpM79ox1OWNFyx6P+xv8ot9tfDiDl9UunOlmbFxpT9sowUG
	eWJToCcIxLfcMjFtUvYdh42grRhC2c52y8Ug8Ddc7uWVmvrhdIDKPw3uJLHkF5dLUFvsMNV6lYS
	33wFpabYSvS6Cc7w8q9+wtMq/71gKs6toxK+TRyv5RARU0bmyPgzSTyo1Ja7FB3f+cGXqtWw5N9
	V5p6i4iLBc1Dtb2xyLNjHgA15uUCkMj3AhTvj3eUIT6ZXHCN6O9j+LVQ==
X-Received: by 2002:ac2:5f02:0:b0:5c5:80ab:f508 with SMTP id 2adb3069b0e04-5c580abf564mr1104464e87.30.1797845731888;
        Mon, 21 Dec 2026 01:35:31 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm17744891fa.7.2026.12.21.01.35.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:35:31 -0800 (PST)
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
Subject: [PATCH 1/3] usb: typec: qcom: gen1: Report a partner attached before toggling
Date: Mon, 21 Dec 2026 11:35:18 +0200
Message-ID: <20261221093520.3310571-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260926-typec-v1-6-31adc19f32c6@ixit.cz>
References: <20260926-typec-v1-6-31adc19f32c6@ixit.cz>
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

gen1_typec_start_toggling() disables the Type-C block and enables it
again, but a PM660 that sees a partner across that keeps CC_ATTACHED and
raises no interrupt. If TCPM already saw that CC while it was not
toggling, it then waits in TOGGLING for an event that never comes: no
partner and no PD contract until the cable is replugged.

This happens when the port is registered with a cable plugged in and
the CC comes back during the port reset, for example because the
charger driver, which probes right after the port, rewrites the power
role command bits. On a Mi 9 SE it happened on both reloads of the
driver with a USB cable attached.

Read TYPEC_STATUS_4 after enabling the block and call tcpm_cc_change()
when a partner is already attached.

Signed-off-by: Andrey Derkach <gabin278@gmail.com>
---
The change from my 19 Dec reply to 06/12, as a patch.

 .../typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c   | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
index b4e3e49664f9..84059abe44a0 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
@@ -399,6 +399,7 @@ static int gen1_typec_start_toggling(struct tcpc_dev *tcpc,
 	unsigned int role;
 	unsigned int try_src = 0;
 	unsigned int try_snk = 0;
+	unsigned int status4 = 0;
 	int ret;
 
 	switch (port_type) {
@@ -440,9 +441,23 @@ static int gen1_typec_start_toggling(struct tcpc_dev *tcpc,
 		goto out;
 
 	ret = gen1_typec_set_power_role(port, role);
+	if (ret)
+		goto out;
+
+	ret = regmap_read(port->regmap, port->base + TYPEC_STATUS_4_REG,
+			  &status4);
 
 out:
 	mutex_unlock(&port->lock);
+
+	/*
+	 * A partner that stays attached across the disable, such as a cable
+	 * plugged in before TCPM's port reset, raises no interrupt: tell TCPM
+	 * to read the CC state.
+	 */
+	if (!ret && (status4 & CC_ATTACHED) && port->tcpm_port)
+		tcpm_cc_change(port->tcpm_port);
+
 	return ret;
 }
 
-- 
2.53.0

