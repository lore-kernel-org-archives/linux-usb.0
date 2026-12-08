Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.3.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721512;
	b=5K8Hyn6lVMXaBTl/LWPg4zFo89hA9svMCmMhFyH4atAc947IYlbcqwjYw/z+x0V93Pi+
	 0ift1ryAnLfKnOx+L6JzRK8H1V8/VzQbY2atLucdTV1+KgiyweSIvC5BCUD31FzWjXd3z
	 A83GsPG9Y5e6zcXqISM4B8GydDVbkr8tVczgmHVDE58jaw/7kw2jxt0zzZLhwnGtzmTUm
	 dncuRPuLb79X1CqelPkSdVcCDDAQAPPbMxN8vLhDaOSp2FqunD/Q/SfANt4G9wpZPAfju
	 S095oOXIyiabAoUF9Z2NIK+d1B4g6JouOYJLH7Kt7sh//3vIWmTAHsgCNIjVGMesXmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721512;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Virus-Scanned;
	bh=ZorH4O+ysdzeWWkRqlTCV5Mu0TEoKWwTwInmBgLfavM=;
	b=Lmr6D8ualqwZGwtMdypiKMDk5ImxX3ffOgb5wzrTWz+eAEQmzWfdegFwQxZKhJ425Amk
	 JJvrQbgQE9USc9UVU9QACst5i5ikuTnWcPbLiQq8VYrMcJmdmW+SBvDna0T/Cwc4EBc8I
	 4JvLylPobdr7YyPVb6udOjAX2yWlFXi0rYyYjLNG5RptGrWRFRUTEz0TzeZwlGvj0Qo4Z
	 BG4E37t/VZXDV8DX4IFc3sVfhZ1G9kYMHrAh9QTLNP8zdjnAhoXcXz0c9VMCYBRjf2fjW
	 Fs1owndofYZfFG9FViAZIH9Qwmp2b3TViklRFhbMrOkRUs/g/c3qOoqAknYBgGBBJ+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ew.tq-group.com;
	spf=pass smtp.mailfrom=ew.tq-group.com;
	dkim=pass header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=IajwWS8M;
	arc=none smtp.remote-ip=188.40.3.216
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89CF2606A688;
	Tue,  8 Dec 2026 09:18:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89CF2606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=IajwWS8M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=ew.tq-group.com; s=default2602; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID;
	bh=ZorH4O+ysdzeWWkRqlTCV5Mu0TEoKWwTwInmBgLfavM=; b=IajwWS8MzvVFGKyKRYbbP2VFeg
	KNTIKv/HmBOSIMteKAeDG7XJsh7xE2vBCY1Pi/D+APsSgs9EGRhdl9bSbUVKcJ5Yso5azmDgGkThs
	RHE+dea2oiCNOyyZ3zYw9Eo3PGWMe3q9JAvAkNmXCZpVL6FmuUoBCHjjOMPhoy0AUnDJrEPCgtdf9
	G8LaCxHsjBXqhRJFrxUxQ8K0I4qz8gly0B2T/qfJ/6Rp2kseiEik4ao59PXR8XuwYaBciFshGRFDD
	CDBxQcrzKLhBKphiPfJ7ByvSj/uN14jqp5DUDjAUtZBKisBey/vjdYntppvimc5n/CSQOYi5tKdhF
	pFTS452A==;
Received: from sslproxy07.your-server.de ([78.47.199.104])
	by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xarLC-000ErB-2l;
	Tue, 08 Dec 2026 10:18:30 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy07.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xarLC-0002ld-18;
	Tue, 08 Dec 2026 10:18:30 +0100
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
Subject: [PATCH v2 3/3] usb: misc: onboard_usb_dev: USB5734/USB5744: increase reset-us time
Date: Tue,  8 Dec 2026 10:18:19 +0100
Message-ID: <20261208091821.1454137-4-alexander.stein@ew.tq-group.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208091821.1454137-1-alexander.stein@ew.tq-group.com>
References: <20261208091821.1454137-1-alexander.stein@ew.tq-group.com>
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
X-Virus-Scanned: Clear (ClamAV 1.4.7/28205/Tue Dec  8 07:27:31 2026)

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
 drivers/usb/misc/onboard_usb_dev.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/misc/onboard_usb_dev.h b/drivers/usb/misc/onboard_usb_dev.h
index e34a8955c8897..695a60a1f37ef 100644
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

