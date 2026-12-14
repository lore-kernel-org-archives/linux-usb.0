Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248001;
	b=IG/rqPM48QF1ODcXejUbAmyuH2m56aya5zH81QO+oFOkPlCr5C7JsVUEprEp9ahN1gD4
	 Vj7pZMNQn/7o7PLHszWaBFKBMVTn8Te3+LWmWHTHsjLWs0Tngvh1/XXJ4dLbrHzl5YGk4
	 hb7xS+QZ3kgZFdtErce9dsU0f5+jP+3QmF7MbSdG/q1yM+5GIv+hGftkUSpDoxcPJ/rDG
	 Accyxtq25hYyjZc3ugwGdUSy9KKzACGao/RHJSm6tWjmLsPNCKUjUqQvCWycw/h0JtKY+
	 4tS+p1JA8BOpr0yhTLnU5ZWMeWvofyV51a6K8UHX5GgIDf0JS7EOOBbTEbU/UEDznJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=0dQ5XaM2WwdK+L9eJFyfHRMkreKcBsgHBl2vaEJWGGo=;
	b=Ayy/scBdh1XmcQZJLoXxgPrY9nvA+qC4ECuyNJHozTJDtgb+3mFU0S13/Kk2K5aLwgRQ
	 8DDlS2Gq9KCebeR85pS25W3ca5o+E0Sf1Na8+RJcbQ70GwY1rGHdA5g1+rubwvOBpjxy0
	 Udu/uR0OpaMlJ7TDI5AZeLBWSXgh0qVZgZnO3VvmOrV3S6CLeuARv6OxVzVD1UpReX5PA
	 wYSpA4j7mWgFWi3j3O5artgllhxgdLQqaTdOhj3ueT6ZLwpL1+x+sNHljixaMAZ9wHnTU
	 j5DfpbyeMrx6sHmdI5doupVpy3fjMDeIwE5cGKfpnbcTpnLPcnolVNKOQbmQGZsHLFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=c7SCQMxx;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCBEC606A697
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 11:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCBEC606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=c7SCQMxx
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-491971ac844so2553144f8f.2
        for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 03:33:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797247992; x=1797852792; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0dQ5XaM2WwdK+L9eJFyfHRMkreKcBsgHBl2vaEJWGGo=;
        b=c7SCQMxxlycqn6YW+hCAW6yDaLNgODEn+mXTDFrKGIdFMn0+0YcVDKFOJHNAO6qywn
         yfFDsueJKi3zBKyezw9amahYyAwrVR1NeoAhlHOQzAqxSTCYpjbxJN2HW77zdJvvRkWW
         K2sfPJv7zatK7yv6sAL5u1sRMJBWolpRPUNc8apaDbghehRKXiQjFquEOFhNdDQrTQoA
         H5PVmNmKNaqGH+/yd9QiJhx7ToNaYUZ6teANsAeriZqX4ExIznwELvXa+etABI3lbfOr
         7AdEWAQjobllUxQiOJZee4T3+/efamz9M2MAFll4J0/bK8Vu9WOJNcP1U5bXcsUqdU4H
         OQxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247992; x=1797852792;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0dQ5XaM2WwdK+L9eJFyfHRMkreKcBsgHBl2vaEJWGGo=;
        b=GIODGFUdTsxU6VUoJNzPWqayXc8zo2WCHaxAMTcn+340kXqD0B2pfu/z5v0si7U1d0
         g8IejtAceJSsVs5re+utG5zUV9a5fIOVapgoA9XFTXr+UJZUlDaroyquIB01oIj+R71O
         oymK7Tn7VF7iNXjuPIUcfrLsCvPraQAMxXl0rQBw1CxsgsEDXKv+9j5N/9o8FaHnlpfC
         dhqwtqDTMrc0VCShSwZe6452FNIfVjwSt9oaCrZPsEJfyHNXQgDQk2pgehhh5L/P3QCJ
         ESCTbzUiGFIA4JvaQHlqo8RCybhipfgnPU+OYdulX0wcErhgXYgaxOA4FO6jyjCRwqkV
         zVKA==
X-Gm-Message-State: AB4q+uGJZogtQsuxyhuxTOH4W3xHg//DRaiukIAz7WI4w4ogzZcWoG59
	E3CSjsXORz30i0XCCkdFrHbD/diUjnlnkqrv0G6Td7MeVCaZg428zz0eGKbXErjdkMU=
X-Gm-Gg: AZFdTZdHIXZ5kltCrbgVgK7JFoZUF0wxXEXsS6tk6jNqSZmlAxnfdzot+jWNRpY+3vR
	PtuaSqG1ExYT66aBUWnf00RvlK+0DEW4fPi9+IMzTAQPLawixULw7WGXPODKgUwV5r83xujQO8T
	NwvCUpF5YXlxuVE2ieNjnBkV7f51I2IPpAThEYwvKR3DimFfbMbXRIh0/pwB31hOxJCsRtJvf5o
	yL8nOT6O1oBVZBRyZL70koT0CuZpu0AmrrfLZhFEzRfZ8h7IIzI0YS2wNyvRVU+kULjtSDjTWTb
	IQg1KzHPldr6HPAPAFXOcJ8jQWecbcdCm/qYBxbBIrPTIsTLDZsyBWKwDBl0AHP9HQRDfeMelp0
	5SJ9J/E35tF+gUlpy3iMa9FOu8B2qPaOTzI4Dz6XlhrMQqZen513CTX7ohcjJe3GPwyuXHQwdWz
	XZEzKNF3xQQEJoNP88A0FFKw9+QU0zW3IMKv2h2/3IwCUlVenss+DqEPImIti3IRa7TlZcEtiUu
	D37s73j+vqVrn1r7A4XBYuzi6e4p+SAT24C6Jf2lVysIlRsMBkNMCS1ZN2xrlKmvKwbwaIVISTc
	LIy92Ocw+iQeqfs7WPokwd1iKHjlQZ+nfILaaHnP0lu+GjpnImutI3C0K/q+Y9huthzYxqEYWA3
	S/UTyJxbkqbYUs0VNHcytNsKvfMEHwOWd
X-Received: by 2002:a05:6000:40e1:b0:48e:3ebc:d242 with SMTP id ffacd0b85a97d-4e55a7d95cfmr9792786f8f.37.1797247992057;
        Mon, 14 Dec 2026 03:33:12 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c209221sm8832981f8f.13.2026.12.14.03.33.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:33:11 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Mon, 14 Dec 2026 15:33:02 +0400
Subject: [PATCH 1/2] usb: typec: hd3ss3220: Use the interrupt trigger from
 firmware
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
Message-Id: <20261214-hd3ss3220-irq-v1-1-47cf854dcb42@flipper.net>
References: <20261214-hd3ss3220-irq-v1-0-47cf854dcb42@flipper.net>
In-Reply-To: <20261214-hd3ss3220-irq-v1-0-47cf854dcb42@flipper.net>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Biju Das <biju.das@bp.renesas.com>
Cc: linux-usb@vger.kernel.org, Alexey Charkov <alchark@flipper.net>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1844; i=alchark@flipper.net;
 h=from:subject:message-id; bh=wYT/HTL2OZKHIZfIOsqlyDbueQ1MhlcdP70YLoi1h9k=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWTLX/7O/tGTeUdxnpZjuWRU/dxc5eXnf5dOP7/x4JLDu
 dNN9vFndExkYRDjYrAUU2SZ+22J7VQjvlm7PDy+wsxhZQIZIi3SwAAELAx8uYl5pUY6Rnqm2oZ6
 hkY6xjpGDFycAjDVu3IYGRYvZulOeGh8xf/X2fNrQrU5OKecKQqvO8foc+KVzU6vs2cZ/kpvK9g
 hx58W6P1nm9/roBPOGa/ZPpmcalugYN6vP6l/Dg8A
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

The HD3SS3220 holds INT_N low until software clears INTERRUPT_STATUS, and
seven of the eight device trees that wire up its interrupt describe it as
level-low, but the driver requests a falling edge regardless.

Behind a PCAL6416A I/O expander, an event that comes shortly after the
handler has cleared the previous one gets lost: INT_N rises at the clear
and falls again before the expander next reads its inputs, and the
expander reports both changes as one interrupt carrying the latched
rise. Nothing clears the new event, so INT_N stays low, and the port
misses that attach or detach, and every later one, until something else
makes the expander read its inputs again. On a Flipper One with a
partner switching its Rd on and off, this happened 9 times in 2800 attach
and detach cycles, and never with the trigger from the device tree.

Request the interrupt without a trigger type, so that the one from
firmware applies. lemans-evk, the one that asks for a falling edge,
keeps it.

Fixes: 1c48c759ef4b ("usb: typec: driver for TI HD3SS3220 USB Type-C DRP port controller")
Cc: stable@vger.kernel.org
Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 drivers/usb/typec/hd3ss3220.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/usb/typec/hd3ss3220.c b/drivers/usb/typec/hd3ss3220.c
index bdd4eaeca753..f8204b4a9c0b 100644
--- a/drivers/usb/typec/hd3ss3220.c
+++ b/drivers/usb/typec/hd3ss3220.c
@@ -530,8 +530,7 @@ static int hd3ss3220_probe(struct i2c_client *client)
 
 	if (client->irq > 0) {
 		ret = devm_request_threaded_irq(&client->dev, client->irq, NULL,
-					hd3ss3220_irq_handler,
-					IRQF_TRIGGER_FALLING | IRQF_ONESHOT,
+					hd3ss3220_irq_handler, IRQF_ONESHOT,
 					"hd3ss3220", &client->dev);
 		if (ret)
 			goto err_unreg_port;

-- 
2.56.1

