Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798899546;
	b=3LFT2tz86uCUQO9XuUMhUITdc0h9Pr+8exYBwv02LwXf+E6ZQnvmZ47x6b8NCFrWg/L9
	 UQHx0zo3ObaEevQcLPaduZ4UT2MGufT4URXqG/D6ro8HB/Vek+dfc82TIacSbJjegRCsw
	 Ybgs2VOjQ7SUlB9sGWfI0fUz2XzFnq/S2ADA6o0ONkLcsdQoJWAdBiKmC/PyqLSQjyjQm
	 Nuxok5SMc8ZjCPFsI/LURmd4VQiNF2Ye0CdXwIMlpSOowbaL5Ws1Qjm5Z8/sx5wrFBWfs
	 pEMYVcG2dDlB5O00AcwUlaxl8pkTeeqK291Oxb56TYDDNnnFXBB7Vkh0lmCaCs/BEZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798899546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eN1Dc3HP94HvXfmBZyseR4jKzfwNRS3VJxbboI7uKIw=;
	b=o6vo6RlQrILB50g0yBP4NKkOoTjlVaPm8FNf1N1TJF6bEo/XhJfzutPmE5awGN/50oqw
	 fuHbIUk+UnHO4ZSYvpDAcE+Eva2lY9MYrzV7+q/i36nOCqOQZB4mfw24/KDwq/V3qbISz
	 qWjAm1WDMamPwTc8R8CIzh5/XZohccuZx7iUqcT6d1eJmqYMVRUWUC8DCwCcgNyoZA2EK
	 WZYXMaTswCUDFCT1oDvwRtLBM0BfmTujIApRkUG/Me5rpvYTRllobQCoKzS4EJ4+ivkCX
	 95fEDqrqgYn6O0zaV1wTXOMfliGoVKvxV4KJDW3dkgE0lb8H0UYJirHkMr3E7mOWoTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mkr1tAdx;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C79E606A31F
	for <linux-usb@vger.kernel.org>; Sat,  2 Jan 2027 14:19:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C79E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mkr1tAdx
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso1047852eec.0
        for <linux-usb@vger.kernel.org>; Sat, 02 Jan 2027 06:19:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798899545; x=1799504345; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eN1Dc3HP94HvXfmBZyseR4jKzfwNRS3VJxbboI7uKIw=;
        b=Mkr1tAdx2CcWmOva34ZaNg5u8ZxgNT5AbKleVa1lNAdiNKPFgMismbyYPgXScnP1Q5
         KmkDXnzE1NjIZojBVNzD3JVx52KPGKX7u9U0xxr4RBecreg2XjNakoUy2uOQRLFUeJaY
         Fri6/XT7elgG51vDKcqj24Y605r8S/Z2QJjT7qxFxw6Tdk0A5BJqkoxzUBxSPMXJiENp
         GDX9e++goWQtzQFdYBCAcGAlgIx6y+CH7g/e3Me6cR8/GINrDB0m2fxMruvD+lpPXZkj
         oalYc/g9nfP4CCvfK2o8RH2MEhI++Y9l6DnDdJ5gpgfdY6eQ+8jCMkYRi8q4Rv5nG5wW
         EGiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798899545; x=1799504345;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eN1Dc3HP94HvXfmBZyseR4jKzfwNRS3VJxbboI7uKIw=;
        b=IyZrkVWYy6N0ld9kBIdZmZXqokGrTun15zBYRZzhJSfLbyKr+Ax0Sw931xYtrPvHpc
         ncTe+xJGwgatLt7+IZpKU3A8DSWKHljndpBIzceO9xhU4nGgCwWVad41eJTnBEiJ+i3+
         v8tdFTKW5Mh7X40+dUQUb1PVVP6kVXJ/Qh6Mh9YrdfxH65SP1s6DFrOYyWxpV/hLEClD
         38q70R0bCGLkvSp4o4N5JM2bXSwVLmiGQk09rykHNfhF6V5Oid9GY8/gxF6C+ZlhDzBj
         +QY/tk1MVJFPcGR8VJ70kkiOF7lT/NQfLzqRUGc53U8i63X0sVWnTzKZ2bEnyS6Y33Yc
         PiTw==
X-Forwarded-Encrypted: i=1; AL+hErHipR25qQse2KO0t9uOf7bXtaKwt7qiELx2FzfHpow+AODpDukA967C8A3194KJ4nSy5TtOdYJTvOw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyOKQ5baEjL4jmfUId59BrWH8tMfP0CDu2/syGwZ3N/rP6h0gD
	o0a+NooO4WexoJ+ELQ/ufHZCypydSV8IC7y6hBW/1j8BeRYU55GqNusG
X-Gm-Gg: AZFdTZcVGHswb20D0o8VSI1osfB8DI0o0gZ7lk9UPk4md8MeBMCQZKGLQcz5jFB9NjJ
	NS+Ta5C0jeROAH8gQ1F9nsAwpQNag8BUC6ORYvVngoXNE0TwzjAbbVn0R1FZ9kKcvbkxLJhyEVe
	clv25rgpzJWqvaJOwGXIanY9Ro3XsMhRvv7qDgX6aF94aW3zOaHi5LCsn/r4DsTljOagpqSoUE2
	t64lSmRy20Ius2cKzdU4b0QIWI2G1/e2gnpeDYz3b4jNtSFMhDZn8OEm/a+/BcUVqHcmthvAuRi
	qzMTmhV+s7cMCMBhboTM21CF2D+CFm578ISQddf1CwYd5LD2CXOo7s+wT9/bF5coxztTdlMOzss
	NKMSnmSrbVv4XoXB34bEfqztStWxV/MAR6rg+kYBQl5OX2ZWYI11WUybvf+F0mW13eDSaOZmsY+
	yepR1QCg38XG4YaaAhy+ROdoi4m24iCrc4eo7NEbV+qNtgQW+Oz2fKPHbDstGqvKoJMhyDdBfKn
	S9eRo0CPpP6puXrLdZ7b/Ye4bnuskjJC/5j/Qc4wy39+1wopeFP7uwW852PlKr78MlfkLAtLsNT
	DaPqLEXey6ST/rF7imOiDzkkrn6l4qlITBfAKE82s83wS8Fv4XTRmt/VO3nTk08ikxwrnj4cYLV
	R/zL8WpXCsFXINTk8bnrPdl6+Ml4szmoO+si53g==
X-Received: by 2002:a05:7300:4349:b0:387:5117:e0 with SMTP id 5a478bee46e88-38b2785a3c2mr53714951eec.7.1798899545262;
        Sat, 02 Jan 2027 06:19:05 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm114719848eec.16.2027.01.02.06.19.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:19:04 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Badhri Jagan Sridharan <badhri@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Alexey Charkov <alchark@flipper.net>,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH RFC 4/4] usb: typec: fusb302: Switch the sink path
Date: Sat,  2 Jan 2027 19:48:38 +0530
Message-ID: <20270102141828.719aefa1e151bf80@lapis-mainline>
In-Reply-To: <20270102141828.7594e14f3b2b21b3@lapis-mainline>
References: <20270102141828.7594e14f3b2b21b3@lapis-mainline>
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

TCPM tells the driver when the port may sink power, but the driver only
stores that. On a board with a switch between VBUS and the system nobody
opens it, and one port can hold up VBUS of another one, as seen on a
PamirAI Lapis One (RK3576).

Turn the optional vbus-sink supply on and off. vbus and vbus-sink may be
the two paths of one switch, of which only one conducts at a time, so turn
one off before the other is turned on.

A path that is closed when the driver probes stays closed until TCPM asks
for a change or the regulator core turns it off as unused, so a board that
was started from this port keeps its power while TCPM looks for the source.

Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
 drivers/usb/typec/tcpm/fusb302.c | 47 +++++++++++++++++++++++++++++---
 1 file changed, 43 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/typec/tcpm/fusb302.c b/drivers/usb/typec/tcpm/fusb302.c
index 67f29937eec2..4b7914d3843f 100644
--- a/drivers/usb/typec/tcpm/fusb302.c
+++ b/drivers/usb/typec/tcpm/fusb302.c
@@ -79,6 +79,7 @@ struct fusb302_chip {
 	struct tcpc_dev tcpc_dev;
 
 	struct regulator *vbus;
+	struct regulator *vbus_sink;
 
 	spinlock_t irq_lock;
 	struct work_struct irq_work;
@@ -787,6 +788,32 @@ static int tcpm_set_vconn(struct tcpc_dev *dev, bool on)
 	return ret;
 }
 
+static int fusb302_set_charge(struct fusb302_chip *chip, bool charge)
+{
+	int ret = 0;
+
+	if (chip->charge_on == charge) {
+		fusb302_log(chip, "charge is already %s", str_on_off(charge));
+		return 0;
+	}
+
+	if (chip->vbus_sink) {
+		if (charge)
+			ret = regulator_enable(chip->vbus_sink);
+		else
+			ret = regulator_disable(chip->vbus_sink);
+		if (ret < 0) {
+			fusb302_log(chip, "cannot %s sink path, ret=%d",
+				    str_enable_disable(charge), ret);
+			return ret;
+		}
+	}
+	chip->charge_on = charge;
+	fusb302_log(chip, "charge := %s", str_on_off(charge));
+
+	return 0;
+}
+
 static int tcpm_set_vbus(struct tcpc_dev *dev, bool on, bool charge)
 {
 	struct fusb302_chip *chip = container_of(dev, struct fusb302_chip,
@@ -794,6 +821,12 @@ static int tcpm_set_vbus(struct tcpc_dev *dev, bool on, bool charge)
 	int ret = 0;
 
 	mutex_lock(&chip->lock);
+	/* Both paths may share a switch, so open one before closing the other */
+	if (!charge) {
+		ret = fusb302_set_charge(chip, false);
+		if (ret < 0)
+			goto done;
+	}
 	if (chip->vbus_on == on) {
 		fusb302_log(chip, "vbus is already %s", str_on_off(on));
 	} else {
@@ -809,10 +842,8 @@ static int tcpm_set_vbus(struct tcpc_dev *dev, bool on, bool charge)
 		chip->vbus_on = on;
 		fusb302_log(chip, "vbus := %s", str_on_off(on));
 	}
-	if (chip->charge_on == charge)
-		fusb302_log(chip, "charge is already %s", str_on_off(charge));
-	else
-		chip->charge_on = charge;
+	if (charge)
+		ret = fusb302_set_charge(chip, true);
 
 done:
 	mutex_unlock(&chip->lock);
@@ -1839,6 +1870,14 @@ static int fusb302_probe(struct i2c_client *client)
 	if (IS_ERR(chip->vbus))
 		return PTR_ERR(chip->vbus);
 
+	chip->vbus_sink = devm_regulator_get_optional(dev, "vbus-sink");
+	if (IS_ERR(chip->vbus_sink)) {
+		if (PTR_ERR(chip->vbus_sink) != -ENODEV)
+			return dev_err_probe(dev, PTR_ERR(chip->vbus_sink),
+					     "cannot get the sink path\n");
+		chip->vbus_sink = NULL;
+	}
+
 	chip->wq = create_singlethread_workqueue(dev_name(chip->dev));
 	if (!chip->wq)
 		return -ENOMEM;
-- 
2.98.0

