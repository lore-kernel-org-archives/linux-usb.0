Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797362526;
	b=Hbn2JjxMzv5vwA1X3pnZC22DcFDUI+v2aO3nrOmhgxe0u+NntMDGywMYpisALlc0qpnf
	 R5lGYimTdSrgeqLmnovS8aEZX2Tzot68Tig82ILqb3BjFjUu/5cucaVyukP7gBLrTYhHW
	 NiX8kDN6ECpPEJB7oCaimQtveVC+6i5SyFa/ZEsu9fvZsoMOi0I3wFFB2U3/oId7S0ZDx
	 WRtGid+Sk+bWT3HWLPoVd8XTav8bWNtloyQ3YoOhX7Etl2L+FQ0rEgQuv/RGTqFHLTpSu
	 eVn3ZeeEnuATYZFMSaeaPZDpyDVZMg1C+5Q/tt/vsj04iZh8PIKAHhb9TrOrb4JeLmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362526;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ffKlbw25E2LOLkgXz6loCLdHnzY9xoGGdGYwSGlb798=;
	b=O4s08SYBOL0BI6wY5LJsvcaAtv4E2Bt+GUNFDjYjl40X7Tgi2MXdJasaMQTGQmB13cH8
	 9awz26q6qj727PuXfWCGeUGygCTT1Q6k0bKMzCyYo8u/yEbHfyl/0yXqNXLvtkJbwHwVC
	 6plcs58e7c05L25o/Mqv5t/TcIu58slMtQk4Bu1OpBc4Ike/fScUwmXMD50VG370yvrqb
	 OF4UReZAIsHQA3Oqsl2E516+FP7ZQ3VzSsYrC1p9QQ7rpIzGBJu/8XIgM2wJ8khvyl5Hu
	 EcR88oIi0DAPmdhXmMPlMEMKco0N4Eu78bysoiSemOl/MbWgoZvEwbUOObv24Qb/Sfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YkwMNeAW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF203606A326;
	Tue, 15 Dec 2026 19:22:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YkwMNeAW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797362526;
	b=w9SkzV8vWeiFtWcJHizF2II+5hEkyCeXLzQP8CXzsRmWuhNcfG2nhfhHSq5Fx1CldkdA
	 v/3n43Dw4LvDV6Zk0kouk51revgye2SSd0XaVcXor5U1A3JNtctH+gZiEeN/5CV77ynew
	 UiqCQS9yJ6TYBdvX4LBewxasNWeeBu2vpDgrJ+ocKyuCCiKb3k+hQd7mbKwPUyGaOT6tL
	 MAZnn0FHKR/9LvgL3dx8YwlJhDiLhH7Y4HhGNSh7bVQMXvlATwRTil9lvoVDTXTDmmlVc
	 9nzw3pKS4vc4G4xagZaEb/w7pwcMV2L5rvbQqRUHHPW8rKhhBam+vfpqDVhlQJ2LnVg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797362526;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ffKlbw25E2LOLkgXz6loCLdHnzY9xoGGdGYwSGlb798=;
	b=e9K0Ega+laOHHcI8FVtvnrIWcaKY3V3r5qCS9BpMZhd9jzNGEIscgljtrMKz1LBKtuNs
	 Wcvo216OCIOYM9t/ToLA/YKZp/CnJJDPrCNJkZPoIRRc179bT7H7cHnV/oRrp9gUaSk4l
	 8y1ZsCIYvIrv2YtDWGSh4qlJK7PVPhXDytEva5yQpnVGAIk5uotN7TVhIbtr7lzxrAzK+
	 J2qWro1ousIAufKOvhSC3hn9qThnoFMAvdlIy0gflqRgIXE3DYe4DKsPdQ8KdndjR65pj
	 nxuCjGHzXlVMy9PnFzwZAFRGZ0/IYcXy5xIy3E1T6PGEYGyBcbViK/qCNCNJcB28vCA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3351F1F01565;
	Tue, 15 Dec 2026 19:22:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797362526;
	bh=ffKlbw25E2LOLkgXz6loCLdHnzY9xoGGdGYwSGlb798=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YkwMNeAWaHOPqKCzLgVN+/k/Ym33zEN2u49KezD7OjA1LhFg6nP2GqSDzsXkVr7YF
	 0SiOPaJhgpgna07v9h+76hBZu0f9UAIEAAwglkSysr0QXZswSyf7Q3DCFFItE9UmS6
	 /iXuw9rJnoZApnidRUM3PO2272+L44o/FcoLjYRgGpjLmxEqmT8xDc6Uzh/z45n2mo
	 7kNJ8ZdQFyI/mZZNeC75TbSie9Ut78auw8sJooYZtWlDox2qISW4/bgu0HuQCIJOVE
	 3X9NwFlRXp5GYEoS2tTjYIMdDdPqrQ6sDXNnGs5gl+b3XhdJ5g+FzuPEID61rcQU5e
	 zU8H6lzYUncSg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B574554304;
	Tue, 15 Dec 2026 19:22:05 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Tue, 15 Dec 2026 19:21:59 +0000
Subject: [PATCH v2 1/4] dt-bindings: usb: vialab,vl817: Add VL815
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
Message-Id: <20261215-h64-usb-fault-leds-v2-1-2ec9f8eb7b14@iav.lv>
References: <20261215-h64-usb-fault-leds-v2-0-2ec9f8eb7b14@iav.lv>
In-Reply-To: <20261215-h64-usb-fault-leds-v2-0-2ec9f8eb7b14@iav.lv>
To: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Anand Moon <linux.amoon@gmail.com>
Cc: Dennis Gilmore <dgilmore@redhat.com>, devicetree@vger.kernel.org, 
 linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Icenowy Zheng <uwu@icenowy.me>, Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1171; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=DCwctANWX4XRdd9/5SQgPtIcFRwfL2NaAnbdSxSIN+Q=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNmKk6OqFNp6T60KU+MKmy+UZbnFiPG2pKlcuMHB1sp81
 9KpP1U6SlkYxLgYZMUUWSYc0riVseTqX38P8wcwc1iZQIYwcHEKwETMzBkZ5toHVhja7nrw/tLt
 fFbTu3v2v3oR+3pJnrmd28OE/uC8k4wMvQF8NUr9vwwtWD0uqsb3K7lHLb/fdazzyx5D8+M/vps
 wAAA=
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Reply-To: iav@iav.lv
Content-Transfer-Encoding: 7bit

From: Igor Velkov <iav@iav.lv>

VL815 is a 4-port 5 Gbit/s USB hub, used on the Kobol Helios64. Like
VL817, it shows up as two hubs: a USB 2.0 hub with ID 2109:2815 and a
SuperSpeed hub with ID 2109:0815.

Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Igor Velkov <iav@iav.lv>
---
 Documentation/devicetree/bindings/usb/vialab,vl817.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/usb/vialab,vl817.yaml b/Documentation/devicetree/bindings/usb/vialab,vl817.yaml
index 1900444bec31..a0653b1d5566 100644
--- a/Documentation/devicetree/bindings/usb/vialab,vl817.yaml
+++ b/Documentation/devicetree/bindings/usb/vialab,vl817.yaml
@@ -4,7 +4,7 @@
 $id: http://devicetree.org/schemas/usb/vialab,vl817.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Via labs VL817 USB 3.1 hub controller
+title: Via labs VL815 and VL817 USB hub controllers
 
 maintainers:
   - Anand Moon <linux.amoon@gmail.com>
@@ -15,7 +15,9 @@ allOf:
 properties:
   compatible:
     enum:
+      - usb2109,2815
       - usb2109,2817
+      - usb2109,815
       - usb2109,817
 
   reg: true

-- 
2.53.0


