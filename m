Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054665;
	b=LIwkE38v3JIZhquWUD0S9NykCseX16PcQ66g0dsx9WFlXec9NXoVZWFLavMmZWPP8fQG
	 lxN8W1Pi0c9BFfXlgIZi9NUetvMEhGlbPs0nUAnQI86eWnJ1gMZq74qrCLiVvuyH2WzAK
	 RUJnJEhDJlVqteJbQYKPiFjXJWA7XsAitcaAtdLu+mxSRe6AQaBWLxX+eDhK2EMfsJnGP
	 2WTEfXQ69GqJYj23e5qWVY5yRCduIJipCHKZvIDx4bxNzA/kqgzetcYi751ic1Cm6j63r
	 n2NaH6Pu3YJAkh4CKlG0Lm/CzlI30IBpHZQEYYSt55FzgWKHzrGexYB0XyY/uEc8BrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=G42l5Ksq5CP7Q5kLGpGMuC8xGFPPLPfRksImx/u9His=;
	b=lraekpiqNQosH8optl2bNpoLirDX4cTrtw3ylSRWRsdjG2MFsQ9hEibxmvar2oHBajf8
	 /8TzcUvEaI+llcNO81KdI9l96GQyUWnkQSyAK+hI6JO7tjk8cWifpPu2Xb9mGX5aqujS6
	 7Dl7VKElwpXFHOXK9mefGHjANwgmSVe+juwpxUuY91UrEJI3RuE7JTb2W++6La79/jRWL
	 az3Vrd/+H5cw7gPP8xUUK1vrkiuH7gHEScEWdAs+7w1AMzgXWAseHCpct2Y8xcqaKIUI1
	 jBZuR2lXcjXkSL+j+MhTcXVFbvAwxJzAXji27mhpRbRL7ufwBTyaVrwvwwnI9r6Ezlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=a3t5qnCv;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2DA3606A332
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 16:04:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2DA3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=a3t5qnCv
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c50ac25cdd4so1322570466b.1
        for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 08:04:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796054663; x=1796659463; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G42l5Ksq5CP7Q5kLGpGMuC8xGFPPLPfRksImx/u9His=;
        b=a3t5qnCvqNOfOjt8HN6M4PZibqdTJbZ22ePfW+adiEM7jx5xvh/CkHdNM9zPrDN391
         9QOpQ5hL4zAbkdQPNa7KhqgXDry5o/ogJqrb1H/vmUdqFskqdSeFfEzFYqz9zaITbJif
         u/Z8B78nkZNokn2WR+cbyf0KgX3qV1QkZIiuPKW3eFlmqA3XRDL9EEcwKkD1BqSO3KLz
         u829d8bv8dbmIqhd2c6Fy4pHQ3Zj6zQ6NURfJcx4tRlV6MlHjCIR/wS4JUdi8h0FvtcA
         P6jrvd9/LECWmhl86s2A+vWCk4zN8RphHqAV5lIQ4I2m0UYS1ldU/pVbOZifkzttxqyz
         dmqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054663; x=1796659463;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G42l5Ksq5CP7Q5kLGpGMuC8xGFPPLPfRksImx/u9His=;
        b=z9gnQeSbrxl3snRUN94gBQunE6D66w/VYBU+sDAHhvmd8mvecTI1bvVlxZxbx/Hcnz
         pLjpAXOLS7vyMspFhJQMJGJ4HujVeqJ8G/alajN563wnHDx/lreDDLj94/VQWI1qoAoS
         AsKEyA9X6Dv+tXPrqKih+Ef85D4FdVER6oYtuogvU63nMZDfuX2TIPbrG2AArz3X1dCA
         S+7tAsxpeeClfVeBjENNQO7ms0KeZpf6KKaKLTmsecAwQse7RVZrFq91f+5nrtlSdpSz
         TtyUhJN4l0OdoFeJe6+3J5WsbFlOIY2ACXzZ87OTFPjI+0nsvUJRXFt3TK7zugd2VlHt
         obgw==
X-Forwarded-Encrypted: i=1; AL+hErFP49taGvBJNomzdKWli4yXPSRDt743iv7ILn8Zo/yXC9grY7qh5k0cc2ILBXiMMn9jjotRI56LSFQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/158MKsvwPUpMP6uUUReGcN8KmVzSoal+UcQcdRLNyhv3AyRSL
	Eyk07EdIYSr7P9PbAqKH34bNYngYUqIe5iZp2UFnkgr+2lQzWaMPSMsC3vAbB2JDXvQ=
X-Gm-Gg: AZFdTZeGp38qidoosegNj1tvDoOz2HlMaLBhRWME1FkOAs6SqdMBLkrIwEfY7zcgEQ4
	8XgB/QYax0lYHDL+Fi4HKcCjyUnNLEu2XFwLstb4Sg6phVdVsIT5xxMeaze4bfCW0PMVzYkUl19
	ZJi1UVAYAP4XhMR1KBYA3256Vo7GHmm90i7KXQUyH/505/H4NzQ1ew6webl08xd2pVcrY+ggxcu
	gmkJKnNR91fdGNqFO82wp9wUErchBiY2hR3kLeQHyaBV+74yDB1ijyyCOTdcl6IhC6KVh1j3oPl
	AVOPncAtk14E/kk5L748nNZnZh+WRCOGuSWStuasPc5Z7lU7df9nsJyf43G5NFGyn6drFDNZSPo
	BMjluIzjkqFbIPM7DCO6cn25jtjXADHm7cpIGk5MhsRBm32wvNeL7RBPevkguwxj8IAr5tbNwLM
	cFgUMDc5TXL13YSy23zGTNOqzWjfGma0SJdMnlwE1RENbN+47aBZlzkBUN9r0xWzc15cW3CBAp1
	/e7mWvXFIa1Z8FnhFgyIjH7GvVrNrpaJyzcLnUvGB9XjbPpmrBVqhOPoUwWew3H5ZxL6vjwfAAL
	2873p11BqP/zXY1Q+iH7TQljwDRIPTjkneZr6YJY8VfFAsCMB2CmTAyohDyZ5Rc78uXldT1Wx1a
	47CDo6063Z2z4H6aUnA==
X-Received: by 2002:a17:906:b195:b0:c4d:4be1:4197 with SMTP id a640c23a62f3a-c513aabb595mr2016621866b.41.1796054662675;
        Mon, 30 Nov 2026 08:04:22 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfe25asm1166455766b.11.2026.11.30.08.04.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:04:22 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Mon, 30 Nov 2026 16:04:02 +0000
Subject: [PATCH v3 4/4] usb: typec: tcpm/tcpci_maxim: only complain about
 vbus when sourcing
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-max77759-wait-v3-4-1ee9034dd228@linaro.org>
References: <20261130-max77759-wait-v3-0-1ee9034dd228@linaro.org>
In-Reply-To: <20261130-max77759-wait-v3-0-1ee9034dd228@linaro.org>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Badhri Jagan Sridharan <badhri@google.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>, 
 Amit Sunil Dhamne <amitsd@google.com>, kernel-team@android.com, 
 linux-usb@vger.kernel.org, linux-rt-devel@lists.linux.dev, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3

get_vbus_regulator_handle() logs a spurious "Failed to get vbus
regulator handle" error during probe and stores the ERR_PTR in
chip->vbus_reg even when sourcing VBUS is not requested.

During tcpci_register_port(), tcpm_init_vbus() calls set_vbus(false,
false) before the PMIC charger providing the vbus regulator has probed
(the charger's power supply waits for the TCPM power supply), or on
sink-only boards without a vbus regulator. Sink-only operation does not
need the vbus regulator, and max_tcpci_set_vbus() already ignores
regulator lookup failures when source is false.

Leave chip->vbus_reg untouched when regulator_get_exclusive() fails,
return the error from get_vbus_regulator_handle() silently, and log an
error in max_tcpci_set_vbus() only when sourcing is requested.

Fixes: 0c8935642cb0 ("usb: typec: tcpm/tcpci_maxim: deprecate WAR for setting charger mode")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/usb/typec/tcpm/tcpci_maxim_core.c | 26 ++++++++++++++++----------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/drivers/usb/typec/tcpm/tcpci_maxim_core.c b/drivers/usb/typec/tcpm/tcpci_maxim_core.c
index 2e6a8906fb32..736d01694745 100644
--- a/drivers/usb/typec/tcpm/tcpci_maxim_core.c
+++ b/drivers/usb/typec/tcpm/tcpci_maxim_core.c
@@ -208,15 +208,16 @@ static void process_rx(struct max_tcpci_chip *chip, u16 status)
 
 static int get_vbus_regulator_handle(struct max_tcpci_chip *chip)
 {
-	if (IS_ERR_OR_NULL(chip->vbus_reg)) {
-		chip->vbus_reg = regulator_get_exclusive(chip->dev, "vbus");
-		if (IS_ERR_OR_NULL(chip->vbus_reg)) {
-			dev_err(chip->dev,
-				"Failed to get vbus regulator handle\n");
-			return -ENODEV;
-		}
-	}
+	struct regulator *reg;
+
+	if (chip->vbus_reg)
+		return 0;
 
+	reg = regulator_get_exclusive(chip->dev, "vbus");
+	if (IS_ERR(reg))
+		return PTR_ERR(reg);
+
+	chip->vbus_reg = reg;
 	return 0;
 }
 
@@ -224,7 +225,7 @@ static void max_tcpci_put_vbus_regulator(void *data)
 {
 	struct max_tcpci_chip *chip = data;
 
-	if (!IS_ERR_OR_NULL(chip->vbus_reg))
+	if (chip->vbus_reg)
 		regulator_put(chip->vbus_reg);
 }
 
@@ -244,7 +245,12 @@ static int max_tcpci_set_vbus(struct tcpci *tcpci, struct tcpci_data *tdata, boo
 		 * Regulator is not necessary for sink only applications. Return
 		 * success in cases where sink mode is being modified.
 		 */
-		return source ? ret : 1;
+		if (!source)
+			return 1;
+
+		dev_err(chip->dev, "Failed to get vbus regulator: %pe\n",
+			ERR_PTR(ret));
+		return ret;
 	}
 
 	if (source) {

-- 
2.56.1.839.g22a8290db9-goog

