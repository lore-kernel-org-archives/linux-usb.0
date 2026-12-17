Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.3.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494234;
	b=0aui7brWkAq08x8iM8mKmaSLWmJLVPgo/4hq5HEgR5F29RoCVqcSWToAb5+BJIMvU3T4
	 JxPzLRXbdNVAcbz1G8f3Dwms73mQG3r+fa8mK11Pllh1Xd7LN06Esdm4aUvBufKaDbgpX
	 OdyJvkK7wQ58HIjabUZqA+bTm9/gWfvveaJfeIQ6633WjGlR5qFVlgRsu/H16ycK9SujE
	 3EwdeEouuLW7QA6YrVNzg+LqnhmAdUCuo90SU4QA6mibAN6IrnObJ6/hvLUGnDR7lzXyd
	 A5WhHYJprkBpSvjNGGLk/FyY9UJGFgZU5kfdrYpvhhLrrIy9WyA+OeuOkrAyXmKVubA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494234;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Virus-Scanned;
	bh=LU9LH2O9S4dlI0cF9X6eRizE9dL1utZEdj1RBMuKD8A=;
	b=uejOJHjnRaroeStwj1pQUlRP6n8JnvjChG+AzvDCbRvgcgvHD49kBvpv6rfSces+KPk5
	 rsXAxfhL3CqRjOIBHLXolMSj5TimFzTGdRcnptGQEZ8pKuA8GFKQ7TQPHgoDZ5f6nqm21
	 eym/j0eOxNaADqyG+I5kExAEgSWCJTDdLEcRuL9Dbnj3X300Mo6y3JYqy8SK3GdUut+kD
	 gcucv75sVL+1Nd33On0rRzqGKa0uXArBbC7NHvfdafj3NOk9NMXHuYQfzdw6KV6tf2H0g
	 8/iG0xqg48uLgCK0uuNLmi/ItHpox2wNmP3uUYS46+KsZhaZOm2704RH46Hok2D+WLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ew.tq-group.com;
	spf=pass smtp.mailfrom=ew.tq-group.com;
	dkim=pass header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=OiQvJSXx;
	arc=none smtp.remote-ip=188.40.3.216
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B84606A329;
	Thu, 17 Dec 2026 07:57:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4B84606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=OiQvJSXx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=ew.tq-group.com; s=default2602; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=LU9LH2O9S4dlI0cF9X6eRizE9dL1utZEdj1RBMuKD8A=; b=OiQvJSXxC+WYAJTmgoxWJ6GpMS
	xRYRGLKu2CEA0mXch2Zr6aKtf0SUzDHl63/UDWf0vvFmTZLu7JOtxxXheVXi370tfttFaFmohhUvw
	2s/v92Tvgih32YSkDZloWXdnqFFro/m6zEj9/3ryv9XXiWQIbsheZzt3eJMnNfdKaQfxi2c/1WS2u
	vaDDpNgdcyXqpJk2xHzH16XYwAQ7zYwOniyYS0txcKbT5VsMkHrVHLCOSqoaUrAAK01VXb+z2GmKi
	XqX+jgma1GctqEZCdNEmMRvuD+QMwl29zWUPL5r3vB8iMNEq1FpZAbwqBhtxGYAemyjNOZPhyOMoM
	76Cb5cdw==;
Received: from sslproxy02.your-server.de ([78.47.166.47])
	by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xe6MS-000FFg-0J;
	Thu, 17 Dec 2026 08:57:12 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy02.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xe6MR-000H1a-3A;
	Thu, 17 Dec 2026 08:57:11 +0100
From: Alexander Stein <alexander.stein@ew.tq-group.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Michal Simek <michal.simek@amd.com>,
	Shyam Pandey <radhey.shyam.pandey@amd.com>,
	Matthias Kaehlcke <mka@chromium.org>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Stefan Eichenberger <stefan.eichenberger@toradex.com>
Cc: Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	Alexander Stein <alexander.stein@ew.tq-group.com>
Subject: [PATCH v3 3/3] usb: misc: onboard_usb_dev: USB5734/USB5744: increase reset-us time
Date: Thu, 17 Dec 2026 08:57:04 +0100
Message-ID: <20261217075706.3505976-4-alexander.stein@ew.tq-group.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217075706.3505976-1-alexander.stein@ew.tq-group.com>
References: <20261217075706.3505976-1-alexander.stein@ew.tq-group.com>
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
X-Virus-Scanned: Clear (ClamAV 1.4.7/28214/Thu Dec 17 07:29:34 2026)

From: Markus Niebel <Markus.Niebel@ew.tq-group.com>

While there is no requirement for a delay between
power on and reset the reset pulse shall be at least 5 usec per RM
if handled after powering up. Increase the reset-us time to
10 usec.

The value is documented in the RM for both types:

https://ww1.microchip.com/downloads/en/DeviceDoc/USB5744-Data-Sheet-DS00001855G.pdf
Section 10.6.3 RESET AND CONFIGURATION STRAP TIMING
https://ww1.microchip.com/downloads/aemDocuments/documents/UNG/ProductDocuments/DataSheets/USB5734-Data-Sheet-DS00001854H.pdf
Section 10.6.3 RESET AND CONFIGURATION STRAP TIMING

Fixes: 6972b38ca052 ("usb: misc: onboard-hub: add support for Microchip USB5744")
Signed-off-by: Markus Niebel <Markus.Niebel@ew.tq-group.com>
Signed-off-by: Alexander Stein <alexander.stein@ew.tq-group.com>
---
Changes in v3:
* Remove blank line bewteen tags

 drivers/usb/misc/onboard_usb_dev.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/misc/onboard_usb_dev.h b/drivers/usb/misc/onboard_usb_dev.h
index 5061a0e97bf20..51f18b40f3793 100644
--- a/drivers/usb/misc/onboard_usb_dev.h
+++ b/drivers/usb/misc/onboard_usb_dev.h
@@ -38,7 +38,7 @@ static const struct onboard_dev_pdata microchip_usb4604_data = {
 };
 
 static const struct onboard_dev_pdata microchip_usb5744_data = {
-	.reset_us = 0,
+	.reset_us = 10,
 	.power_on_delay_us = 10000,
 	.num_supplies = 2,
 	.supply_names = { "vdd", "vdd2" },
-- 
2.55.0

