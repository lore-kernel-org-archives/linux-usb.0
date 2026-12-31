Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.77.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798711457;
	b=zAb6PmtXE9hSuimFUk/QFiU3sHTPfRfnMpu3fAxpBEchiwQzEnK+F3Ho/Ed/35aFRuRD
	 lUVinDds+BhE6jM6/SM7okvWKj/FbqA5rX9aLGUghaGfUqGK2ghKc1edALOHUjtXS2eI5
	 h3WnDyD4B9Jjl/3kanRBnyIxPPsi6AwFGdk1kOn7//o4q7nHk4VE+fye0Sw3GUKchvqVD
	 BCkimj1m0cKSslrG6UTVxz6NoRpctjWs5L4Z6AOcFqr5CnihQD4a1xs2l7N0IGBBxEYz9
	 MDu2gu1Gw2amYBddkcUwxGoeENL3Ba8dXNg12OHSKLeSlDQ3azNmqfpAjfbE0cTwGGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798711457;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Info-Out:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-JNJ;
	bh=bcG5SxVBfFozIKwgonprB+3HlU1yOMuS09vXLksaLQk=;
	b=wPx1hSPEJE1u5Gwi7GawVmHFZfEy2eLA0YMtvlQxG2cIlfewJPxk3wIo3Pnt3/x1swl7
	 MY9vahGY4dQ46OnhKyd3v7hduWIBmWwMpeyMFkXoEj4m35TPNeCRyUEll1yHLmPD2QmhX
	 JFs30lLNL+P6Gern0053gDzcd0tXMQ8zxmOuKSpBIuc74/nw3LETf8P02e8mmm8+PFSPQ
	 XmdxMzSIU5SVQPoQ+ix33qQG1EtVW1K5E9Rp9RAztlSBZuvP3SAMeGBEHN+FkGXC1078G
	 SRmJEJ5iigWnuKTyiyDbKuqp7HJaCYL8t9srKaVuWOAklaY67zVxwuRz+IjqLwIK5Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=EEci3mND;
	arc=none smtp.remote-ip=57.103.77.201
Received: from outbound.st.icloud.com (st-2003e-snip4-11.eps.apple.com [57.103.77.201])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA29E606A695
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 10:04:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA29E606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=EEci3mND
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-100-percent-4 (Postfix) with ESMTPS id 41D4B180054F;
	Thu, 31 Dec 2026 10:04:13 +0000 (UTC)
X-ICL-RepId: 01a2cb8e-a60c-7e4e-805a-bd2cb6e110d4
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1798711456; x=1830247456; bh=bcG5SxVBfFozIKwgonprB+3HlU1yOMuS09vXLksaLQk=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=EEci3mNDbkeSpCVDS+WzyZxGdGxtfv+1pSEBrDUi7DTIt9z7pMxPtd91x6MaK4DogAmiK84cbFZ9COCpxg881f2tgw5pRB2C3KjwZ5490xfFaKsVq2x6QJX2Q5MTjZjzb3Rh51O5NJNowJLzUsOIoGtd/OdjlcMJsYBbQTmqGGI2ysDN/0OB7Fn/rQatDReCsl3FRuMUXffcpfC5Jeh4MfbWNyakOnG10zl32pZ0L6fidLNqlhlJn3cv8G7IfM+GwdSeempRiKLoZNb4jduCNKc+7WbPjurt88K42YhdE5c6awzvkNZ+xylmo3jvM1Dvln5m73mwBBNr4Z/EszT+DA==
Received: from localhost.localdomain (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-100-percent-4 (Postfix) with ESMTPSA id 3842E18002F5;
	Thu, 31 Dec 2026 10:04:11 +0000 (UTC)
From: Yating Zhou <tingsyscl@icloud.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Matthias Kaehlcke <mka@chromium.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Wei Xu <xuwei5@hisilicon.com>
Cc: Michal Simek <michal.simek@amd.com>,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yating Zhou <tingsyscl@icloud.com>
Subject: [PATCH 4/7] dt-bindings: usb: add GPIO-controlled 2:1 USB HS switch
Date: Thu, 31 Dec 2026 02:03:10 -0800
Message-ID: <20261231100313.16933-5-tingsyscl@icloud.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261231100313.16933-1-tingsyscl@icloud.com>
References: <20261231100313.16933-1-tingsyscl@icloud.com>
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
X-Authority-Info-Out: v=2.4 cv=JYkpPkKV c=1 sm=1 tr=0 ts=6b36289e
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10
 a=0u88_lx4zrEA:10 a=VkNPw1HP01LnGYTKEx00:22 a=c8vfPlyRl1mTKFn8zNL0:22
 a=6evCNmm64C19iywaAURd:22 a=gEfo2CItAAAA:8 a=v3ZZPjhaAAAA:8
 a=hElvy1eVAupRfXtCeH0A:9 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzOSBTYWx0ZWRfX6amelog9RP1x
 Niu975B1RxgIHgfLVBQW3TQIRKvQIbVHh2zM7GU4T1Jxbwo9h5s0EvLKylxE2L7KzLrtjYiGwRB
 r7zeBP1ghvxzPCinFJPnDcMj/NK5wCY=
X-Proofpoint-ORIG-GUID: qsBTuNJSfODFxecEJ1z3YHdsbitcjODb
X-Proofpoint-GUID: qsBTuNJSfODFxecEJ1z3YHdsbitcjODb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzOSBTYWx0ZWRfX047EtMavFDO8
 +PFo6VCqPYCUbSQ/OD82L1vlpPTvtM4dv4LTS5BOUf9AvmH8DVzjKyt93qPNszY93JprPfr5EeI
 hC9CeDY4gQgWyDjlMRb//99sHd2DxGGdE0ly/tz7228mnD6qgzVlaTFlMQF3O/lezIibfVXFgyt
 +dwSH1g3dyA9Bi/OutQsVA6v0509n2M4uoLxlWpSzACHJ7sEyoLqU54/wt0NxZMZcsrOtBFj8oP
 7W+0dtjf0p1m6aulbjfU7XVNpsM8+oQwIy1HY+Xj8nvRIk6ddgvWqZz1VFIV/kMBl8ViflDPQVb
 uORMIETZVM87f6lbac05OzdhoaS5DTp/QnfSgHdw5SxR7J+ZwjQCU298yDq3zA=
X-JNJ: AAAAAAABkBThL2OCKpsKf+38x8ppO3pkaQQbk8XnlR6qS/LQkowYOlR63+2wdn6xhEXN9x
 pnUFATPTZAx36D3njnDre0gz6ikb+IZJPi8gsq/u7a/0crQkexqyGQn+yQPKCHkvyleUb7
 nwQQSYVgK2rzgWTItFODhbvMtwn0oVB4DHiMfjw6sgZpRkgIX+1R/idWHSJcV5jlVdILdq
 M2SNbzMxPmP/4qerIlX3KD9jrIE2mqSCoURHsITdx4LWlJYgDRlJi41mR+Tft7d40DMYGd
 LBWMQmY7giuyoapgzHwvRJ5JBfBiGp7bZ62RXzOCCb8lrdn9eTLvoTiEJR+zy5ULgT8gaT
 cyRnxUljWGRKfUa0bcsDwHususWspRic7NwFQDRrALO6JnhkVM6UCoD3bKYWxwI7aFUR4p
 GFCAUfFUW/j6QQ2qacGf5qTqg9EqVZDu1kcEj1cDYm/itYuBcgTQ7dZ1N4hHB6D23RwXaz
 4WNQSklABkOufnDlQ/T0UNwRwA161fKdUKWVbEKGBSQi0Rsa+y8XJp14F9hby26a9me1Rh
 ECmoBXAhBSg6W0Gb9apWGmuK4xOvRiY6UKdUUGF2S2Vm3EusW+EqXVoGrzDBlFzETE9IWg
 FH1l4ZJarY10pM5JtMiiLaUPiR7H3yExQ5LsOhXmz7HzykkPO2RPjg20klMUj2g+I+Tzrr
 MtG2CEyayibjjmIvtUNmoUgA7rft+weHje5wXkupPs0gsjCZkTXWLX/FDfciTspaIJegZ/
 pPabFL4ReqHRqjit3wrP/3zYmXumhIoPcNhfuay06gPZr2w2YUxbJDsTicVVF6xWBksSKd
 qSHSXxtFZVD/nReIx8BxxEuDoErgyt+1lgvILPHkqmGS+17YJs46YE/wmKnNU5UoHUcwg8
 SnY4D1lh9Z5Ou5/Fli6nCCfU8r8t1/EsZ0ciEQi7dyrMAECsjMO+PPx/MHKFc=

Add DT bindings for GPIO-controlled 2:1 USB 2.0 High-Speed (D+/D-) analog
switches such as the onsemi FSUSB30, which multiplex a dual-role USB
controller between an external USB connector and an alternate USB path
while relaying USB role changes.

Signed-off-by: Yating Zhou <tingsyscl@icloud.com>
---
 .../bindings/usb/gpio-usb-hs-switch.yaml      | 122 ++++++++++++++++++
 1 file changed, 122 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/usb/gpio-usb-hs-switch.yaml

diff --git a/Documentation/devicetree/bindings/usb/gpio-usb-hs-switch.yaml b/Documentation/devicetree/bindings/usb/gpio-usb-hs-switch.yaml
new file mode 100644
index 000000000..41537ad12
--- /dev/null
+++ b/Documentation/devicetree/bindings/usb/gpio-usb-hs-switch.yaml
@@ -0,0 +1,122 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/usb/gpio-usb-hs-switch.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: GPIO-controlled 2:1 USB High-Speed (USB 2.0) switch
+
+maintainers:
+  - Yating Zhou <tingsyscl@icloud.com>
+
+description:
+  A GPIO-controlled 2:1 USB 2.0 High-Speed (D+/D-) analog switch such as the
+  onsemi FSUSB30, routing a dual-role USB controller's HS data lines between
+  an external USB connector (e.g. Type-C or micro-USB OTG) and an alternate
+  USB path (such as an onboard USB hub).
+
+  When a host or device connection is active on the external USB connector,
+  the switch routes the common port (port@0) to the connector channel. When
+  no cable is attached to the connector, the switch routes the common port to
+  the alternate channel. USB role changes are relayed to the USB controller
+  connected to port@0.
+
+properties:
+  compatible:
+    items:
+      - enum:
+          - onnn,fsusb30
+      - const: gpio-usb-hs-switch
+
+  enable-gpios:
+    maxItems: 1
+    description:
+      GPIO controlling the switch output-enable pin (e.g. /OE on FSUSB30,
+      active low).
+
+  select-gpios:
+    maxItems: 1
+    description:
+      GPIO controlling the channel select pin (e.g. S on FSUSB30). When
+      deasserted (logical 0), port@0 is connected to port@1 (HSD1). When
+      asserted (logical 1), port@0 is connected to port@2 (HSD2).
+
+  vcc-supply:
+    description: Power supply for the switch IC.
+
+  usb-role-switch:
+    $ref: /schemas/types.yaml#/definitions/flag
+    description:
+      Indicates that this switch acts as a USB role switch relay between
+      the USB connector and the USB controller.
+
+  ports:
+    $ref: /schemas/graph.yaml#/properties/ports
+
+    properties:
+      port@0:
+        $ref: /schemas/graph.yaml#/properties/port
+        description:
+          Common USB 2.0 High-Speed port (D+/D-) connected to the USB
+          controller with usb-role-switch.
+
+      port@1:
+        $ref: /schemas/graph.yaml#/properties/port
+        description:
+          Switched channel 1 (HSD1+/HSD1-), selected when select-gpios is
+          deasserted (logical 0).
+
+      port@2:
+        $ref: /schemas/graph.yaml#/properties/port
+        description:
+          Switched channel 2 (HSD2+/HSD2-), selected when select-gpios is
+          asserted (logical 1).
+
+    required:
+      - port@0
+
+    anyOf:
+      - required:
+          - port@1
+      - required:
+          - port@2
+
+required:
+  - compatible
+  - select-gpios
+  - usb-role-switch
+  - ports
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    usb-hs-switch {
+        compatible = "onnn,fsusb30", "gpio-usb-hs-switch";
+        select-gpios = <&gpio25 6 GPIO_ACTIVE_HIGH>;
+        usb-role-switch;
+
+        ports {
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            port@0 {
+                reg = <0>;
+
+                usb_hs_sw_common: endpoint {
+                    remote-endpoint = <&dwc3_role_switch>;
+                };
+            };
+
+            port@1 {
+                reg = <1>;
+
+                usb_hs_sw_typec: endpoint {
+                    remote-endpoint = <&usb_con_hs>;
+                };
+            };
+        };
+    };
+...
-- 
2.47.3

