Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.3.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721512;
	b=zJkuwBLJxzUmT8NzKgEzlQQzha2hYHTLoRTcMnzoabgWuPgBN/9mSrqzdhdrqiajW/wz
	 hN6vYrCi4A+QCiybd0qlJi73LkG/QWdu3yF7pZpqk5hWqQFF1G3VDPJOFSJiwUWJ9ELxm
	 R+Fa/Tdm1TK/hrLWQnNzSs3iIGm40HIlZKbP9QJRB/SVQun7Cxwk5za6bzRe0UP92Yasa
	 4paUEB5D3VATSD9lzf57AQMA/UTGR3C1OrJ56kg55mBb4Ym0ZJ/Syp21EJaztdd3oS5zi
	 3Y/MMiP1J+EIi/H/LgZ/uh94cqC2wFBEU7dRXhivOXsFQW1ju5pYSjlIK1B9mi6aZEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721512;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Virus-Scanned;
	bh=n7F1S6ouoknQT79hKWzrFTZZUDARoGaN7GgRlZKwv2Q=;
	b=L9FRrtKVTpI6hm4b1RUXxXZW6346iTgFIm/9LdpCJCEbEHZEIrFgG60RYUSapAgnYspP
	 ROXS+ON6+3XJd7ZqQza/CffzjRGvjS6eLwiSq8Q7cMtNIM8tFZDaZ0YlKLp5zMoF2UhVY
	 aFsoIp1tGipA8Z0leKua75A/rxGSmKROsbEIkAM/wNFK5i6W8sEwJsqvSia5R6+EW5OQp
	 unpSpPchF4j+IuKnznJUXA4e2jafT4VLGWEVe7audi9bf9zeLh+4d7vsBWAx45kJ4AqNU
	 NQfT+lqluRwYewrhao3ExZS/3Jx/dzwjVC1lOAA0egeo3PsuN2eWXOj04sksiJq2gMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ew.tq-group.com;
	spf=pass smtp.mailfrom=ew.tq-group.com;
	dkim=pass header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=gnclsUjH;
	arc=none smtp.remote-ip=188.40.3.216
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EBEB606A338;
	Tue,  8 Dec 2026 09:18:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EBEB606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=gnclsUjH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=ew.tq-group.com; s=default2602; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID;
	bh=n7F1S6ouoknQT79hKWzrFTZZUDARoGaN7GgRlZKwv2Q=; b=gnclsUjHIlvtcg1dbzOyaxEPMk
	8nuKzTDP8iG22T+KIjjjGvYZvS8JfmuFJ2LAjz07mkwiuz+blPRaFCXuxLt7ro7nSZImUoThYKpd+
	KuI3TvW2ZIk+3nFCQ/UmZonlm9GzgK+7HiEXr7R5LxC7xM7fmHNx1QYRyzrpiYXq5QYe35uKCGic+
	sqHqbqv9BVt5OVIMqJ+8nntZNgLvPdVi7YAPlh3VFnMGmIIX9SooYzY9f6HSGzYfKFiSHNLNCYS6Y
	bwDO+kaUMEu1ZKeCCL21f7Vxt0xbhyokC0XQyz7hF5+K958o1aqabbOxV6gD3120Z+wBNOahp5vY4
	/RvZdQwA==;
Received: from sslproxy07.your-server.de ([78.47.199.104])
	by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xarLC-000Er0-1b;
	Tue, 08 Dec 2026 10:18:30 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy07.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xarLC-0002ld-01;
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
Subject: [PATCH v2 2/3] usb: misc: onboard_usb_dev: Add support for Microchip USB5734
Date: Tue,  8 Dec 2026 10:18:18 +0100
Message-ID: <20261208091821.1454137-3-alexander.stein@ew.tq-group.com>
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

This 4-port hub has nearly same interface options. Add it as compatible.
Support for dynamically reversing direction of upstream and first downstream
port can be added when needed.

Signed-off-by: Markus Niebel <Markus.Niebel@ew.tq-group.com>
Signed-off-by: Alexander Stein <alexander.stein@ew.tq-group.com>
---
 drivers/usb/misc/onboard_usb_dev.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/usb/misc/onboard_usb_dev.h b/drivers/usb/misc/onboard_usb_dev.h
index ab99bf28649e0..e34a8955c8897 100644
--- a/drivers/usb/misc/onboard_usb_dev.h
+++ b/drivers/usb/misc/onboard_usb_dev.h
@@ -176,8 +176,10 @@ static const struct of_device_id onboard_dev_match[] = {
 	{ .compatible = "usb424,2422", .data = &microchip_usb424_data, },
 	{ .compatible = "usb424,2514", .data = &microchip_usb2514_data, },
 	{ .compatible = "usb424,2517", .data = &microchip_usb424_data, },
+	{ .compatible = "usb424,2734", .data = &microchip_usb5744_data, },
 	{ .compatible = "usb424,2744", .data = &microchip_usb5744_data, },
 	{ .compatible = "usb424,4604", .data = &microchip_usb4604_data, },
+	{ .compatible = "usb424,5734", .data = &microchip_usb5744_data, },
 	{ .compatible = "usb424,5744", .data = &microchip_usb5744_data, },
 	{ .compatible = "usb451,8025", .data = &ti_tusb8020b_data, },
 	{ .compatible = "usb451,8027", .data = &ti_tusb8020b_data, },
-- 
2.55.0

