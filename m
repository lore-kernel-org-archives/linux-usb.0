Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795974136;
	b=ke6G6WJre40h0aPh706POL/B6d4W0mXikR6uhQKGfCF+ys2LPehM8yTh2lrCb7zxP8F/
	 tYlLyTAmNZMyZ9eTXH8eF0KOfKkdtY0xl4TE91qtFkJnigJCEV00znjIKHZR0V5cJnim1
	 oXWq7iGRZwvq2Omb6/SFz4PXucWaVkdW8GiIKo873S7nRRl5zZIoOiONJv0R8AVQnRagf
	 Jwb7jTAUL+PlEttWc9Q3zkN3vZA2M1w3QjmH12yFYHYUboM+9IVOVFI5+iNsGBE9Y5hAT
	 n0N/JvjewAzgVzV6jGbsTZmrawB9nl6kJbE36PIayJE3whyze/D1OMykSMwWeA7gwlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974136;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META;
	bh=nEPP+4Bjl1ByMflnudw2FB4DNH51ufkOGFGjdmW3RYE=;
	b=WM+puME3X0nIvJY95qb7vuztYkjSbSEX2mvIx0R5cEY0djcAHUgdtorBwteABrj6LKqx
	 k4du5+ETlPw3Ado+oFG4itsuOyzVqXZXMMqS/Fs7P0sxMcEPgd4BzSJz/AKkdIPlUNUXg
	 lVoXlohrEvbKUl4q1Qj/R0C+LyIhc0P1XJJu+A02eyaT5nmufUfuP/y1pqMjR0vUAhY3K
	 GY05RASxoHSz045BS2onZBsUaCoprr0cFwbkhEG4R0YURtJ/0pSXvUJunSg6u3Ulat950
	 gNw/BNkw0/grNq+kv0Dd6YiK5W6VXRzqHggj0oiiQEBY7lC5S1QIroeEt5tU+EC4iWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=FoEB358N;
	arc=none smtp.remote-ip=80.241.56.172
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F09A9606A32A;
	Sun, 29 Nov 2026 17:42:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F09A9606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=FoEB358N
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jcvc150yGzMl0T;
	Sun, 29 Nov 2026 18:42:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1795974129;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nEPP+4Bjl1ByMflnudw2FB4DNH51ufkOGFGjdmW3RYE=;
	b=FoEB358NUPsx+6ePpv+yAML1nskIeYJg0C6oU7ow/ljkZtWvB+a7jkB5XsVhtKEKOJQerO
	w0hiVX4+SC5IW4BXhn+IyCMDctrAeSyVj3BDDVJ6xaNsa+g8HVA+RKcmcdA7caeVzrzLIU
	y/dA8Tn8iSmtk26IzxFRMTKGZtG+TWs29n8zRhAHfTSgvGqFBjj7P73Up1DrxgJbi32eJb
	7q56gS0ubIfbf4Od++79DI5aTWgHUkBL+qJXCBXoXKVdiB+cz6+rBjJA6zhPFyWNl66aFG
	gdMAnFUeM+1GHo6qYUrHTgPSk8O1EGGS/kR1tOJWwbHsWHDhgtaxKN7X7K1J0g==
From: Marek Vasut <marek.vasut+renesas@mailbox.org>
To: linux-usb@vger.kernel.org
Cc: Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Chanwoo Choi <cw00.choi@samsung.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	MyungJoo Ham <myungjoo.ham@samsung.com>,
	Rob Herring <robh@kernel.org>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] extcon: ptn5150: Make CON_DET configurable
Date: Sun, 29 Nov 2026 18:42:00 +0100
Message-ID: <20261129174205.292359-2-marek.vasut+renesas@mailbox.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129174205.292359-1-marek.vasut+renesas@mailbox.org>
References: <20261129174205.292359-1-marek.vasut+renesas@mailbox.org>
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
X-MBO-RS-ID: f61b039c2c91bf385b9
X-MBO-RS-META: nyjreps8g7jnehaxfsrhxa4ys7fdt6ki

Handle boolean property "nxp,con-det-enable", which selects whether the
CON_DET signal is output on Pin 5 of the chip. Chip default is disabled,
which is also the behavior when the property is not present.

Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
---
Cc: Chanwoo Choi <cw00.choi@samsung.com>
Cc: Conor Dooley <conor+dt@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>
Cc: MyungJoo Ham <myungjoo.ham@samsung.com>
Cc: Rob Herring <robh@kernel.org>
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
---
V2: Check regmap_clear_bits() return value
---
 drivers/extcon/extcon-ptn5150.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/extcon/extcon-ptn5150.c b/drivers/extcon/extcon-ptn5150.c
index 0b96b58b42124..8eada4de56e61 100644
--- a/drivers/extcon/extcon-ptn5150.c
+++ b/drivers/extcon/extcon-ptn5150.c
@@ -45,6 +45,7 @@
 #define PTN5150_REG_CC_PORT_ATTACHMENT		GENMASK(4, 2)
 #define PTN5150_REG_CC_POLARITY			GENMASK(1, 0)
 #define PTN5150_REG_CC_VBUS_DETECTION		BIT(7)
+#define PTN5150_REG_CON_DET_DIS			BIT(0)
 #define PTN5150_REG_INT_CABLE_ATTACH_MASK	BIT(0)
 #define PTN5150_REG_INT_CABLE_DETACH_MASK	BIT(1)
 
@@ -362,6 +363,13 @@ static int ptn5150_i2c_probe(struct i2c_client *i2c)
 	if (ret)
 		return ret;
 
+	if (device_property_present(&i2c->dev, "nxp,con-det-enable")) {
+		ret = regmap_clear_bits(info->regmap, PTN5150_REG_CON_DET,
+					PTN5150_REG_CON_DET_DIS);
+		if (ret)
+			return dev_err_probe(info->dev, ret, "failed to enable CON_DET\n");
+	}
+
 	/*
 	 * Update current extcon state if for example OTG connection was there
 	 * before the probe
-- 
2.53.0

