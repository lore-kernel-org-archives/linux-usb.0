Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798201873;
	b=OeUHimfbCc9uVq8ABDdv3q4yD8K+ISeLF4ZlV5D4ei7LlhCmWF1b2922270KR50DxGIx
	 JYmStmpnUMT4ThJgrN0Db9vTuOEeLuIBFOCMEfDWRoCeKSk435G5EZHsdi+9zSN3gPddv
	 Z1wK+KwQvs8UDlaReSZczDHdP6wIYTwiVBjFErFpQq+hFf/UAIJr34YJAxtCEbSPr4Vwd
	 hzGZH40pfIDeOIaB+otaymm+nTMm7JdKRn/1irF8eCGZHYsIAVrTrreeYkJsMpazD2Gjd
	 a9gQKCkssmyALTeuxEyFiR7YLY6Ig3bEbFEDPJs9k02gBtRiVyJCGtrEOdc9gteAv3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798201873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=5g/ejsok3zgc1dU/t3NS4OjlK2f6mB9+dvzCbB48ayE=;
	b=Ouss0Jglam4FIb2MffM7N0LDSC7KoFtcdMlTeArYPw+AvdMc/QGSmEf+Pj/cKWYaBDcO
	 /vg2Nn30NsH7vQ2lTMbayfAXTxvaD2JNrTrVmPqYd3CKDTIoKoZ+EZCRczpnhb0BSzynI
	 w3kO/v908nnh6PviBB4F6z97l4p7qpQ5Lln5P2oOV1zAxGK1qUNTb3ARPcbRpW6lj32QG
	 C9oIUbRVEE6Dg6Z4vNcoV6a5iFOw7nQunxsHdRtuhuzwMLNFWfxnGfjHZTWKTwESA61VV
	 vvZtPpEMejnMcRopMxxAoLRiD0XNMe8FUCpldnJRCOsUYmnO5UD6ummmlxHMQhObtvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VKWtG0n2;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5A83606A31A
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 12:31:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5A83606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VKWtG0n2
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e9fb9ca464so1569854b3a.3
        for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 04:31:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798201872; x=1798806672; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5g/ejsok3zgc1dU/t3NS4OjlK2f6mB9+dvzCbB48ayE=;
        b=VKWtG0n20tnnKuR9+de9Nxwd46oYJ05J3r5wdDaojx5FpENRdD4aWru4dVgiuM7n4U
         WznaoodPZbiOSP2mjTHutOPZ6kqy+RT5S5kEYuwtd2ZvBF73PL4c3LVkaWysrLvUUCpD
         1HaPy5DioeecJZ0Ymu0nDSDjwIsYsQ02drYjKHsrrfOCfvTPcasNoT3Sg3TeNC9wA5Vh
         Zw5337MHY4odG0ZyW5feBQFzS/xFaoArfu9wt70pgSxTlZ3RGiatg2j44bLZS6fvuWDX
         WqHr3WzmLEgKPLsm0BtiihGEYCy5WFHEBEPFMVN+MIkSy0yfazz4WZy4GhakbSbkXpSi
         H6hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798201872; x=1798806672;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5g/ejsok3zgc1dU/t3NS4OjlK2f6mB9+dvzCbB48ayE=;
        b=CuParinl9jRl3s0yZHOnAilCEfRR9hq0KZsz0tWU1OA3w7sXZ5hPmTRCs9Y78VVd2Y
         0yBvRXsPKqG1j8XYnNOgsjqmRZncTOiOlVhwgrOZ6NyUSN3midpGJpddc4EbqCuV4R6y
         gRgLKqNYdCsoQCzisgvdS2NHW0kMVCz+tDdnfI0dkBGndFiT8sWXVN4PL43UkrX1ht4j
         sR8AO1pLJV7g+TVER5+C1jYeV4Txb68Ns9ccMAEv8KQLCsdP1X83x5aYHB40a0TLRa6v
         XNq5m9onOOSZaS5Y/fc3BqW/rNCTo5mep2ZJ5iNCsznQqtoRgMs6nTHlVMOGDy3MT4/U
         tRNg==
X-Gm-Message-State: AB4q+uFoO1Xxu2ZREewZCYhB21AUXBK4MbuAwqF8aTVYDd0gD/tkuZfq
	Ho013LYBO37Y45i8ANHWhszJy5QH3xO9RUNx68ZMvaOJ//wIUxGvhJRf
X-Gm-Gg: AZFdTZf1hhmhx7Oh28KLk3f6zZnEkRxoBG15sfvWikAlwwfUBABh33mpU0YoE/l71uH
	TYxKSitzdWKPUQOsOgqco+5y4/RCymsWgoaHVNcRvVbkVRMqVVaaC48JrjnvhuvOHZj92NKJEAb
	K4rTRSbUQ9f0jpfCu5PTZfiBlF1el7oWHdt/4M7b2Z9UTKpwKtTYuWQ0odSpwYgy2OaMJIvmj4d
	RReIGc7tk4AyYdpQSgVAPLWgvxYkj9DvHY/c0ZWRlU+xm/tXX/rsR3OUyFqYdjJwWK0sDzJoQ4A
	b8LYfspuLfZ+0eavbNMJ4BGAjhhshGMba3cEMuVBeQHUkaNK6BNo5zi9P2uaMP486DXH5yXLhGu
	vtSDYsgxYKR4EBB1UdR1IUlxsLDqxA6Abr4vn8XAYxrkx+hzV4SbbQMA16s/8II2vEZVehUvXNh
	iOk4gd03vY755YIrspG660/fE8v+JDCoCvVGo65Dk7pJdxRTWYB8PHhakzu8C7Lrnpj4RRZVAXk
	9flvQ731pKE+z/2TmwqarIvIrzWSnXulbt98Jc8T6xcrR31Lx1z3zuaw2A1pLNlG8v7ZsmWEl32
	RVhEz9xT6SW8wPEJ7OroDblRAZ1EosVN9+K+aZyZXJFGvg==
X-Received: by 2002:a05:6a00:21ca:b0:8e0:eff1:af70 with SMTP id d2e1a72fcca58-8f274e1daeemr9889081b3a.60.1798201872085;
        Fri, 25 Dec 2026 04:31:12 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cbb5sm15059477b3a.38.2026.12.25.04.31.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 04:31:11 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] usb: typec: stusb160x: free IRQ and disable vbus on teardown
Date: Fri, 25 Dec 2026 19:31:05 +0700
Message-Id: <20261225123105.933655-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

stusb160x_remove() tears down the partner, port, role switch, and
regulators before devm frees client->irq, while the IRQ handler can
still run. In stusb160x_irq_init(), error paths also leave the IRQ
registered if unmasking alerts fails and leave vdd_supply enabled.

Mask alerts and free client->irq before tearing down resources in
stusb160x_remove(), and free the IRQ and disable vdd_supply on error in
stusb160x_irq_init().

Fixes: da0cb6310094 ("usb: typec: add support for STUSB160x Type-C controller family")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/usb/typec/stusb160x.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/typec/stusb160x.c b/drivers/usb/typec/stusb160x.c
index a2ec0565bd85..de546d38cad4 100644
--- a/drivers/usb/typec/stusb160x.c
+++ b/drivers/usb/typec/stusb160x.c
@@ -459,15 +459,21 @@ static int stusb160x_irq_init(struct stusb160x *chip, int irq)
 	ret = regmap_write_bits(chip->regmap, STUSB160X_ALERT_STATUS_MASK_CTRL,
 				STUSB160X_CC_CONNECTION, 0);
 	if (ret)
-		goto partner_unregister;
+		goto free_irq;
 
 	return 0;
 
+free_irq:
+	devm_free_irq(chip->dev, irq, chip);
 partner_unregister:
 	if (chip->partner) {
 		typec_unregister_partner(chip->partner);
 		chip->partner = NULL;
 	}
+	if (chip->vbus_on) {
+		regulator_disable(chip->vdd_supply);
+		chip->vbus_on = false;
+	}
 
 	return ret;
 }
@@ -801,6 +807,13 @@ static void stusb160x_remove(struct i2c_client *client)
 {
 	struct stusb160x *chip = i2c_get_clientdata(client);
 
+	if (client->irq) {
+		regmap_update_bits(chip->regmap,
+				   STUSB160X_ALERT_STATUS_MASK_CTRL,
+				   STUSB160X_ALL_ALERTS, STUSB160X_ALL_ALERTS);
+		devm_free_irq(chip->dev, client->irq, chip);
+	}
+
 	if (chip->partner) {
 		typec_unregister_partner(chip->partner);
 		chip->partner = NULL;
-- 
2.25.1

