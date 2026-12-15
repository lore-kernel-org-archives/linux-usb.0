Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797362527;
	b=ZUV2vn5m+MnMmXY5m8UkbVJK5kqbO/uq3N9whnYE14nkBfAuLRpn15ZcYKvNXDJg6BlH
	 LbqEz7qsiP7XH1Ln4FYTxAHLXhWxhYhhNqP8Wxa/WQkrp+IO4YT2UuVuJdG88dKuOT9rB
	 GLt1MIi+WjltXfh6WzWPkYJjPXe/Bah6sOpM6XUyvkqvJlFUwpRgUZwqfA3VG9v24THSY
	 z/p52A5gBeOJ/fE1mlEAvUN+bQ7y84EQaVkecwDPzfQKL1KiHo7Dl3xxLKwvk2W36MWMz
	 cl+85Q0uqI+5Rg/ZPWQrORufJOeHpDzOR0kEkcPmwZd2FhRs/t1xexRiCd6XyBk8mOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362527;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=T5jNGaT60JT484tVyRQ3oCtFrJZ0VS0t+62Q3Hr0Sss=;
	b=s0Q3GE88+orGn/QgDLKpV1Ff16hXiwiS+7c3pJUCd4PQce04Y19cJxOvho6sKxU453IT
	 4bEsIrbV7IcrJfOovCgJvIj23qkUytC1OFkz5ck0vS9tycvVJgVeHHjf7EuIFUQ4AEKV7
	 uALVoXFu++VFFPvWauPIQds+T4q1mSysOY4AXSJ77sPXc6+0P+RVNzkRqSYcZXhstLD6B
	 ST7W9rbVOYZiU16NswnJx6SQEKmthfxDl+luy0r+MeAQk+WXVWLO9ei0O/Lkj4/Em2UBo
	 5hhk+9vSo4iwBI4qZ2WIYnjvpzbK9k/ibaX9mxrEFLGmbAFQeEY4o4R29qtAqraN2Cw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V7HT+UOj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F195606A32E;
	Tue, 15 Dec 2026 19:22:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V7HT+UOj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797362526;
	b=u1+z6OJC/W9EBt6ATn+WxENG+nx2+VmsYCd1F2d3HkHFQgRS70M7UOCYIJ2Mxg+yEvn0
	 uPguaaaFDE1E3f0j6IitfWmVkS4QxHbY0i9q/0HZIE2sGxFP+4lBZDHuedf8oxucBwVkf
	 lMbTol9HaFlxHaurkugsxn5sscx1if5m9Uyq4vvP8S32FAwx/GJCbM0zV+h2P/W9Etj8S
	 /Lwqf9bVFgwHM0FmKhYxDebLZoCE/cjOcNl6pUQhwFh0QVE4KBvNt0H3AwELDmVWxpICU
	 T3Un3ruvXk/+ApstnvdAcBTBbtj2McKzu70Zoc7g8yw32J0VAhQSxZziv6U44gZnqcA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797362526;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=T5jNGaT60JT484tVyRQ3oCtFrJZ0VS0t+62Q3Hr0Sss=;
	b=FkVUnM9SFcuoX6675d2QLTUdYrRYZcDWB2nh7/xGp7ytsvwrcG/WPz/98+9NHq0TjdtM
	 oIBkDebpPSeggAOug/bZq6JDJqU8cYS/Mvc3w8Cgrtrl5LASKU4Mkm8BluV2gzcGB9b/m
	 k495BRxoRwcGrdj47SNN9tYijJBYGF6u8eVwzLPK3PiV1kZoT3Z5pIt8JHBzxfcc+jcHN
	 jTPdJAiIjOkbQFyVIh2HUbklqUo/FOThZ+5OZit7EuuIPjVHCbHFduUO6D0OEfG4n9tc6
	 HYpJrsoaeXWyz/zP7wh0o+la04pJe6nK9eKlMogm/hR/LWkMJEPU6rsOhQ2zRBBI4lg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6412A1F01566;
	Tue, 15 Dec 2026 19:22:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797362526;
	bh=T5jNGaT60JT484tVyRQ3oCtFrJZ0VS0t+62Q3Hr0Sss=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=V7HT+UOjG0591TKWc0wbMR23G3PJR0APn51/fp8AI9j4Se2ofcWRfubkwJWHA2p8f
	 q6PG4tHltrjqcueyYFZZIlmtDvt8KVQ7yjv1h96wJYBSJ5e7f/8R8e2pwoVzbGi+Ug
	 jRETQMFUfiIYdHE1YSGRYdoVdxj+u9T0bvSjUABDRtN/AsJ7DfS7hXiyrp8oUsDfeC
	 RyRu8yIh9jH64IkBAKZc7GlIwCBHkDogzHDdkPzlVTtoKl1cEHQwc6DH19oxO4WueH
	 mMj9oq6v9F1sDctro8EH62tHxSaf+U0XJnJyr0iJoNclsJWoli0h0ym/e2t8FRQmYE
	 Nv2D6aZiFn6WA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E69CD54313;
	Tue, 15 Dec 2026 19:22:05 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Tue, 15 Dec 2026 19:22:00 +0000
Subject: [PATCH v2 2/4] dt-bindings: usb: vialab,vl817: Limit the port
 numbers to four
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
Message-Id: <20261215-h64-usb-fault-leds-v2-2-2ec9f8eb7b14@iav.lv>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1004; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=isYBgje2zJ2gawjY2WEyLvFNCX8RjM26Bp9ESoP6jsw=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNmKk6N9Pv39eksv9KzQ9G3ivGzzTzg4XLdSV00+/1Jh6
 sF72/1KOkpZGMS4GGTFFFkmHNK4lbHk6l9/D/MHMHNYmUCGMHBxCsBEZGoZGR5tX2AqIXk1lCcu
 6BzLRuOYo91PnCfz37n59a5J0crynycYGWb7ab/cdkC1OP+gI+vfe8ICxefKwmNMz321iTZq+Hw
 ylg0A
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Reply-To: iav@iav.lv
Content-Transfer-Encoding: 7bit

From: Igor Velkov <iav@iav.lv>

VL815 and VL817 have at most four downstream ports. Limit the reg of
the port nodes to 1-4, as genesys,gl850g and terminus,fe11 do.

Signed-off-by: Igor Velkov <iav@iav.lv>
---
 Documentation/devicetree/bindings/usb/vialab,vl817.yaml | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/vialab,vl817.yaml b/Documentation/devicetree/bindings/usb/vialab,vl817.yaml
index a0653b1d5566..61b0dd99191e 100644
--- a/Documentation/devicetree/bindings/usb/vialab,vl817.yaml
+++ b/Documentation/devicetree/bindings/usb/vialab,vl817.yaml
@@ -36,6 +36,18 @@ properties:
     description:
       phandle to the peer hub on the controller.
 
+  ports:
+    $ref: /schemas/graph.yaml#/properties/ports
+
+    patternProperties:
+      '^port@':
+        $ref: /schemas/graph.yaml#/properties/port
+
+        properties:
+          reg:
+            minimum: 1
+            maximum: 4
+
 required:
   - compatible
   - reg

-- 
2.53.0


