Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001980;
	b=uAVXisOu1CqAYmuGof6E/KnAOo//ZQpEVUathb9Q9ukGEUMiLbtL5Y7VPRfyAl9n1PjG
	 gTbcXnvDIKCNUnRnRTeNmHIxGcj+juQUSL7NbmL5NrJgOK7Rjsa/RcCJmD9hni1Irtvu1
	 J8zMTrDglgHaBGMzsvFRH1n4np0JjtByQ8Q/eiVTOi9G2G2N6VWA/y39T1efFgPvio93h
	 cPLpE6hHHijbYHAeQS5Is6hzZaR25mUmAEeMDoiqkBTRkUA4GJGS5J1au6K/TWlgtcnR9
	 HeXHRZ2oAePVpyzQeghZawVy1i2JoYlFYGlzidUI0bET18dQAIbxL2F/dBrRac47Qog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001980;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=3EFeQRl9yxyhigtNyKbCbFlxc0WhLNI5zWrhgGk2Szo=;
	b=lHFEKeYeDGHAb68BZ8iwwBEmivJzU0wEaW/WTInKbmjbeGGJZubu9rg7DSe1ZgnClK+g
	 UQJhHmEVfOInL/k9wNp/YsFGfMawA/IGPtGOXtNBVu9+M10mSoIi95BTkjjVhkPWrnxmL
	 5rRM/XzbO7CuZ3mOrIzgGwD9y0uXeo02acKr+xHpleD5f1eexe8s9xNN3/VT6SrltXOyd
	 JXCM5KIc6nuGsW3iOf6dcEPnDTvPNnzwoGXpi5nngPXDHZCO8QcJnOUhtK8/Z3LY1ly7/
	 x1W4a+sUt6ZgTrUhzk0jKc69npyDcyb8qOj+rpEdESPm3EC9Vn4UL2+gDTq4Kkte+6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=p1dz5cnQ;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A692D606A325;
	Mon, 30 Nov 2026 01:26:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A692D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=p1dz5cnQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=3EFeQRl9yxyhigtNyKbCbFlxc0WhLNI5zW
	rhgGk2Szo=; b=p1dz5cnQ93r99eY59zqxm/ekakmQuIm4el4B474rfE9tzpCyF6
	PJk94qa01UK9A6bMzshQTCZ0fADc8AoB1dfNbluagB5jSFBPDXeTOAaLY9nxtVbb
	9w1F7qT1+6Rqay/pKJBEw5vCeFdvu11po7d2JmEmrDzEX0Xrx5e7+33Os=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.184.233])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgAnqDyr0Axrb4MOAQ--.1468S3;
	Mon, 30 Nov 2026 09:26:06 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Thinh.Nguyen@synopsys.com
Cc: gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v17 1/3] dt-bindings: usb: snps,dwc3: describe two connectors on one HS data bus
Date: Mon, 30 Nov 2026 09:26:01 +0800
Message-ID: <20261130012603.189458-2-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130012603.189458-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261130012603.189458-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgAnqDyr0Axrb4MOAQ--.1468S3
X-Coremail-Antispam: 1UD129KBjvJXoWxtFyrXF4xZr17GrWUXF45trb_yoWxJr1rpF
	Z8tF4ktF4qgryfZ3sFy3W8CwnYkF4kJrnrJr1UJr1UZa15Wr1rXF43KwnYga4UCF92va4a
	934qga43X3W7CF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBqb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUGwA2048vs2IY020Ec7CjxVAFwI0_JFI_Gr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_Cr1j6rxdM28EF7xvwVC2z280
	aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzV
	Aqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S
	6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JMxkF7I0En4kS14v26r1q6r43MxAIw2
	8IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4l
	x2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrw
	CI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI
	42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z2
	80aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU5Qa9DUUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREGB2sLZCEIpAATsL

Some designs route two USB Type-C receptacles through one High Speed
D+/D- pair with a GPIO multiplexer, so only one connector drives the
controller at a time and the device tree has to say which role-switch
input and which mux state belongs to each of them.

A mux'ed data stream on one bus is an endpoint of that port in the OF
graph, not a port of its own, so the two connectors become endpoint@0
and endpoint@1 of the High Speed port, next to the Super Speed port@1.
Each endpoint carries "usb-role-switch" and the "mux-state" that
reaches it, and the multiplexer is referenced with "mux-controls", so
an existing "gpio-mux" controller is used as is instead of a private
property.

The High Speed port definition stays optional: a single-connector
controller keeps describing one plain "endpoint", the two endpoints
are required only when "mux-controls" is present, and the two states
must be opposite so that the two connectors cannot both claim the same
data path.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
 .../bindings/usb/snps,dwc3-common.yaml        | 106 +++++++++++++++++-
 1 file changed, 105 insertions(+), 1 deletion(-)

Changes since v16

Rebase only, onto v7.4-rc5 (fe6ff8d5d675).  The window reworked the dwc3
gadget side (Thinh Nguyen's End Transfer series) and the dwc3-qcom glue,
but did not touch this binding: snps,dwc3-common.yaml of v7.4-rc5 is
byte-identical to the v7.4-rc3 base of v16, so the "diff --git" section
is unchanged and applies with no offset and no fuzz.  The series is
regenerated as a whole, so the AI-assistance disclosure paragraph that
the v16 cover letter promised back into every patch is below.

*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and ran the gates quoted in the cover letter; the design decisions and
any errors are the author's.

diff --git a/Documentation/devicetree/bindings/usb/snps,dwc3-common.yaml b/Documentation/devicetree/bindings/usb/snps,dwc3-common.yaml
index 6c0b8b653824..1f23840fd1f2 100644
--- a/Documentation/devicetree/bindings/usb/snps,dwc3-common.yaml
+++ b/Documentation/devicetree/bindings/usb/snps,dwc3-common.yaml
@@ -26,8 +26,84 @@ allOf:
       $ref: usb.yaml#
     else:
       $ref: usb-xhci.yaml#
+  - if:
+      required: [mux-controls]
+    then:
+      # A multiplexed High Speed bus only makes sense when the controller is
+      # dual-role and both connectors can switch their role independently.
+      required: [ports, usb-role-switch]
+      properties:
+        dr_mode:
+          const: otg
+        ports:
+          required: [port@0]
+          properties:
+            port@0:
+              required: ['#address-cells', '#size-cells',
+                         endpoint@0, endpoint@1]
+              # A mux'ed High Speed bus has exactly two connectors, as the
+              # two endpoints of this port; a plain "endpoint" or any further
+              # endpoint would be a third data stream and is not described.
+              properties:
+                endpoint: false
+              patternProperties:
+                '^endpoint@[01]$':
+                  required: [usb-role-switch, mux-state]
+                '^endpoint@([2-9a-f]|[0-9a-f]{2,})$': false
+              # The two connectors must claim opposite mux states.  Kept inside
+              # this branch: JSON Schema evaluates "properties" of an absent
+              # property as true, so the same "oneOf" outside the branch would
+              # see both alternatives match when "mux-state" is not used at all.
+              oneOf:
+                - properties:
+                    endpoint@0:
+                      properties:
+                        mux-state:
+                          const: 0
+                    endpoint@1:
+                      properties:
+                        mux-state:
+                          const: 1
+                - properties:
+                    endpoint@0:
+                      properties:
+                        mux-state:
+                          const: 1
+                    endpoint@1:
+                      properties:
+                        mux-state:
+                          const: 0
+    else:
+      # Without a mux the High Speed port keeps the generic graph port
+      # binding, so single-connector controllers are described as before and
+      # the per-connector properties have no meaning.
+      properties:
+        ports:
+          properties:
+            port@0:
+              # "port-base" leaves "unevaluatedProperties" open on a plain
+              # "endpoint" child, so without a mux the generic graph port
+              # binding is used here: its endpoint schema rejects
+              # "usb-role-switch" and "mux-state" instead of taking them
+              # silently.
+              $ref: /schemas/graph.yaml#/properties/port
+              patternProperties:
+                '^endpoint@[01]$':
+                  properties:
+                    usb-role-switch: false
+                    mux-state: false
 
 properties:
+  mux-controls:
+    $ref: /schemas/types.yaml#/definitions/phandle-array
+    maxItems: 1
+    description:
+      Phandle to the multiplexer that selects which of the two connectors
+      drives the controller's shared High Speed data bus, e.g. a
+      "gpio-mux" controller.  Each connector is described by the endpoint@0
+      or endpoint@1 of "port@0", and the endpoint of that connector carries
+      its own role-switch input and the "mux-state" it is reached in.
+
   extcon:
     maxItems: 1
     deprecated: true
@@ -411,9 +487,37 @@ properties:
 
     properties:
       port@0:
-        $ref: /schemas/graph.yaml#/properties/port
+        # The High Speed port carries the controller's HS data stream.  Two
+        # receptacles sharing one HS D+/D- pair are two mux'ed data streams of
+        # that one stream, so they are two endpoints of this port and not two
+        # ports.  A single-connector controller describes the plain "endpoint"
+        # of the graph binding and is unaffected.
+        $ref: /schemas/graph.yaml#/$defs/port-base
+        unevaluatedProperties: false
         description: High Speed (HS) data bus.
 
+        patternProperties:
+          '^endpoint@[01]$':
+            $ref: /schemas/graph.yaml#/$defs/endpoint-base
+            unevaluatedProperties: false
+
+            properties:
+              usb-role-switch:
+                type: boolean
+                description:
+                  This connector has its own USB role switch, registered
+                  against this endpoint.
+
+              mux-state:
+                $ref: /schemas/types.yaml#/definitions/uint32
+                enum: [0, 1]
+                description:
+                  State of the High Speed data bus multiplexer which connects
+                  this connector to the controller.  The two connectors of one
+                  controller must use different states.
+
+            required: [reg]
+
       port@1:
         $ref: /schemas/graph.yaml#/properties/port
         description: Super Speed (SS) data bus.
-- 
2.53.0

