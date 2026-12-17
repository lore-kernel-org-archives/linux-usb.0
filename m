Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.3.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494234;
	b=Hq18izYRRQL3qamzFhlB+G1t8UJMBXF+5r66k8JGZrUjyEo5qyfH+MsOrcUFKVrZqsmu
	 n6pMYqebT1IdGJI75OgRj3psI24omPW2oDeZECAzOrCx2ZB5cz+CQplcZM1XolSfs8w5H
	 s6u8Bh7P5g0ntyAHO9V1Ni/mdRhk1QcWh65Wm/qeuAvkLbZ77vZGYuf9fhIF1Bec5YOIA
	 vrMXP/aU6sDDkD0iuDRHZKRHGFIM6Tbcvezi3LSyChR4VHtXflM+OBbTtRy5txtYIdzcE
	 EDi/fdEzSH2Z1RhYCntSnNslZizeQGduXdyg1/ujoK+v/LvZZFrIT1mUYLveYZ2ZVQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494234;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Virus-Scanned;
	bh=GvJpihENiDEjBeLcaxjlyJW3YqxNDocuFBeN7ZHNhk0=;
	b=iDAFme82AggQuwA9hw2ZTykuNzI2Zjw+qw38Wj57RNvk1F0aDZjb3XeT3q9P5+u6HUQB
	 Rd3YebrXt/hRUEfalGUHewHJt42KkwqZ1DENEiZttcL7cyUzzykoKbwgf/aWlZ2HSh6gV
	 UyZ6p5diKqARphqa4JEuxxJbS1mw5zBhydDf2sMH91oVw6CcZ9VyuHoiqes2iOIma+T36
	 qLvVPcLKcsELBA7opI2xrst4JeM9cn1Qfew8NISoJdyi0t1tWPJvaPd0yg5Fwxn1IQkK/
	 rcdKbYh2o9AOJx+0ipyORLgyAhUR+R/+vYQo1YlkUFSS1aoGTw04z2RK7XLkQctiDGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ew.tq-group.com;
	spf=pass smtp.mailfrom=ew.tq-group.com;
	dkim=pass header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=E3x2v9do;
	arc=none smtp.remote-ip=188.40.3.216
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4C10606A32C;
	Thu, 17 Dec 2026 07:57:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4C10606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=E3x2v9do
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=ew.tq-group.com; s=default2602; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=GvJpihENiDEjBeLcaxjlyJW3YqxNDocuFBeN7ZHNhk0=; b=E3x2v9doY6zyrcnpGz/cFD3aal
	du7we+0iCcnYlR7iWEzPoWveXna4k9CgCM0Y8/9Zb8yioX0Bvt8mebsFqGO7hRTMoKrPVYuVa8NiD
	KWRWTPFWSWIzm82j37I9weAQ+3wxg/rIRoOfvf6ZNAm4ssUFpmaYG8Xhde1rPOudvGLYNoe+FI9Xj
	DOsWNcMwngPiqpy47gxSdouqDNeDmViPsAN2cAzoZ27hk485si0RvSruULN5tYXzmouUtRwJ/otka
	h50aAT+3UmmtIndQGfAcwudfmRe6TJeLv96csM3cA2JxTKLdOzFiDD521JAGf4e4MYjvAhRah7V0b
	Lz1bIWbw==;
Received: from sslproxy02.your-server.de ([78.47.166.47])
	by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xe6MR-000FFO-00;
	Thu, 17 Dec 2026 08:57:11 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy02.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xe6MQ-000H1a-2u;
	Thu, 17 Dec 2026 08:57:10 +0100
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
Cc: Alexander Stein <alexander.stein@ew.tq-group.com>,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH v3 0/3] USB5734 support
Date: Thu, 17 Dec 2026 08:57:01 +0100
Message-ID: <20261217075706.3505976-1-alexander.stein@ew.tq-group.com>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Virus-Scanned: Clear (ClamAV 1.4.7/28214/Thu Dec 17 07:29:34 2026)

Hi,

this series adds support for USB5734 which is almost identical to USB5744.
The feature FlexConnect is hardware-defined for now.
Also increase the reset time to 10µs as the minimum is 5µs.

I've put the changes into the corresponding patches.

Markus Niebel (3):
  dt-bindings: usb: microchip,usb5744: add support for USB5734 hub
  usb: misc: onboard_usb_dev: Add support for Microchip USB5734
  usb: misc: onboard_usb_dev: USB5734/USB5744: increase reset-us time

 .../devicetree/bindings/usb/microchip,usb5744.yaml   | 12 +++++++++---
 drivers/usb/misc/onboard_usb_dev.c                   |  6 +++++-
 drivers/usb/misc/onboard_usb_dev.h                   |  4 +++-
 3 files changed, 17 insertions(+), 5 deletions(-)

-- 
2.55.0

