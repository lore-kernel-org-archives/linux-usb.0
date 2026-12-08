Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.3.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721512;
	b=sp2J+zt7qIxfrZeSST77pHBI1lxd/AH0C2Z79Y1y0tI+ExAfbox82Zqpc9O1DY6pmdgZ
	 pBBY0NFU2lDIGeiTxPck5nF+uVlHlROe4JaAX/N7zZuMxV5fwvC83B/HE8sdw3VWbFuny
	 xVbppDsfQcQ8/MOls5f4li0IoJl+cExi0MMm2LLB6G5N45Zp1kvJvKgfp75OSxd6LyFcE
	 aCQ80bAgbkZqzsbDlE7x9ZxzuDTKTr7pVayVvd5TerCrS4cV2BDPhcKJIJh+aP8YPO+rw
	 GcdiCnworVaQnaKRpVQuaW+/Xcjs6Lb2wf0k/Y1ul8BlXKvHz17pXHQOZumBGlQ2lmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721512;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Virus-Scanned;
	bh=lUh2xm2LDd/9nv851XKDTmV/Tp5Sw+Gq3783gVQOixQ=;
	b=W3LSgV70PFfzy4m1yH6lBHAUJT2lm3M8Yd8I2zuwvlZeb3NiQEGxx3g0OBLK4ApoqvJj
	 wfF/Mb9q0DX4iOWpqzLfalSx4MtwWcq5dKhtGDGuLAdMgpH6EMVQ5ml3f8qLb3OtE66JZ
	 TY9J5xq7tviPLvARK+Ym00jNL8j22jcXBXpNv3BQfgQiZTlbbklAlwimgEdQMbCJI0G7/
	 oFC3ZRJCWdvpDkIaWWCHeE1F07jNUPaQUuyL2Qr8eoS+w60JuPgUgJU823/xhicLIM2d/
	 RVT2U4x9D8kXNmzRE5dZiPnkzEV6sREf9yvx6Ex353m0DTEngqwviirJozprTcM+zeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ew.tq-group.com;
	spf=pass smtp.mailfrom=ew.tq-group.com;
	dkim=pass header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=KSdLPXMg;
	arc=none smtp.remote-ip=188.40.3.216
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4803606A32D;
	Tue,  8 Dec 2026 09:18:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4803606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=KSdLPXMg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=ew.tq-group.com; s=default2602; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID;
	bh=lUh2xm2LDd/9nv851XKDTmV/Tp5Sw+Gq3783gVQOixQ=; b=KSdLPXMgjssr/B+zglEHsmeDQw
	NHf3WwljsAmklKwAOKaOvwu9MwN0nEgQqp3Ba/pS/cnh8dpb2DARN+SYcLXMAWTA1nkLV7GwJXGFs
	V96JKhwi3CTf7RPRHhjKQj9OPEQIJ3UEZyPN2ChGKhUV+Ks1c8Weqql0AJFtgGdY/oD5uqc6D9ECT
	FyVgl2QzZBT4o3DnCPwqGYFispY0yF3zYkVj1P1LwhrvpgDyrRUc9CvmP1LJKMpkrG/H69RxqZymj
	yCSNyCkRCsgCkTA25gv2eE7BMpcyuGAQEaV8eAWIqB9IMr6+e4NpENz1bG4FiY4S3jkXP41+xG84+
	3MkG6t4g==;
Received: from sslproxy07.your-server.de ([78.47.199.104])
	by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xarLC-000Eqt-0O;
	Tue, 08 Dec 2026 10:18:30 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy07.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xarLB-0002ld-25;
	Tue, 08 Dec 2026 10:18:29 +0100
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
Subject: [PATCH v2 1/3] dt-bindings: usb: microchip,usb5744: add support for USB5734 hub
Date: Tue,  8 Dec 2026 10:18:17 +0100
Message-ID: <20261208091821.1454137-2-alexander.stein@ew.tq-group.com>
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

USB5734 has nearly the same features and interfaces. The main difference
is special Mode allowing to reverse the direction of the upstream and the
first downstream port ("Flex Connect"). This feature is accessible at power
up time per hardware design or at runtime. Runtime support can be added later
if needed.

Add the USB5734 as compatible.

Signed-off-by: Markus Niebel <Markus.Niebel@ew.tq-group.com>
Signed-off-by: Alexander Stein <alexander.stein@ew.tq-group.com>
---
 Documentation/devicetree/bindings/usb/microchip,usb5744.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/usb/microchip,usb5744.yaml b/Documentation/devicetree/bindings/usb/microchip,usb5744.yaml
index c68c04da33998..6991bf5c540fd 100644
--- a/Documentation/devicetree/bindings/usb/microchip,usb5744.yaml
+++ b/Documentation/devicetree/bindings/usb/microchip,usb5744.yaml
@@ -4,7 +4,7 @@
 $id: http://devicetree.org/schemas/usb/microchip,usb5744.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Microchip USB5744 4-port Hub Controller
+title: Microchip USB5744 / USB5734 4-port Hub Controller
 
 description:
   Microchip's USB5744 SmartHubTM IC is a 4 port, SuperSpeed (SS)/Hi-Speed (HS),
@@ -22,6 +22,9 @@ maintainers:
 properties:
   compatible:
     enum:
+      - usb424,2734
+      - usb424,5734
+      - microchip,usb5734
       - usb424,2744
       - usb424,5744
       - microchip,usb5744
-- 
2.55.0

