Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128227;
	b=1bEhVIPJMHsCga3xCaZnVW1sxhrpP+7AsmObksaqHQ+cHeDjfz3U2tQY6HIXVdac5SJI
	 5seot1MuBF0W7rfF1tH6lAmvb4br8rNy7MepGSydHnt+M3aqHLdKqiirjsKwuMsTRG/dc
	 vMHIlTGiiaaJtBlot2nZrmIJAbG5NVtokcqYRNgwMSZtKfynHdgwHxKZPPcvDtjEEidX7
	 ovX+sh6ZAbL8moIarP7+i9Q81vCIJ4x7uB4F8H1DUW0ukCB30Xm4l7DPMPn8Tp+1N+iDe
	 tVSiMPt3nOQgwwfVg+PUof6XWxu8LmN2F07PlCbEnFEbu45jdTSrseW4UOCSNyvm9CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128227;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=JK2ycLu65Uw4V7VNADG+XhHjvH9i9g8CCC0Oc+XMlVg=;
	b=OpsnlGTNSQKwW1vymZDTySDX6j4VG0orC6cXGet5lkDZEIq5A5dFVZxzYRmyXuUXZRXI
	 d7+zfuuYgz2AY8QxVqyY0lQ1lz3PiJuFPsx4/y+d8BtHaszUTVWjqkI/WKE1XXyOTBMG9
	 bhgWm4yT7cBEZomi7gdiPGp5Nz4l3deWvilh9TaKb1vKKSaNB7IEOYklF5VEDgVLUYu2K
	 Gr53oFjOKyuCFqX7VZ6JczmoQ0RN6fEymnJh8w/Gfv5kvZpewNbeWhVcHxO5rsuJFa3fD
	 +VK00juZwdHBXJOgApngATCnLZCrnTz6GYmVVjklBsTpUZ0UR2OVPn/xzvtSREXlimA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=pJjQS4Ue;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5F2CB606A31A;
	Tue,  1 Dec 2026 12:30:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F2CB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=pJjQS4Ue
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Transfer-Encoding; bh=JK2ycLu65U
	w4V7VNADG+XhHjvH9i9g8CCC0Oc+XMlVg=; b=pJjQS4Ueo/5txyjaA0f/fbfKT6
	0/UEYhMGwGhreBrosOO4iOZ0NQ4vKAOWijRyH/vBf4yCHl81KXiYPqf5D5Dcp9kD
	pDxkiITVbiSA49sHBgEhGxxbcDTJA0FFCnhXGVB3FhSWu3pwePBhgMPbFdtyCeXz
	Sev9nenu39+XPebfA=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.184.233])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgDXPyTavQ5rei4XAQ--.1257S2;
	Tue, 01 Dec 2026 20:30:19 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: gregkh@linuxfoundation.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	balbi@kernel.org,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] dt-bindings: usb: snps,dwc3: document usb-psy-name
Date: Tue,  1 Dec 2026 20:30:18 +0800
Message-ID: <20261201123018.2965784-1-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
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
X-CM-TRANSID:3pYKCgDXPyTavQ5rei4XAQ--.1257S2
X-Coremail-Antispam: 1UD129KBjvJXoW7tF1UWrWrKF1UAFWrAF43ZFb_yoW8ZFyfpa
	yak3yqkw1vq34Sv39rKF18C3y7u3yDAF1UKr1DX347Zas8Za10vrWakw15ZFy7Ar97Aa4a
	9FWagr98Jw1UCF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUkvb7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_tr0E3s1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwV
	C2z280aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC
	0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Gr0_Cr
	1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JMxkF7I0En4kS14v26r126r1D
	MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr
	0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0E
	wIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJV
	W8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAI
	cVC2z280aVCY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxhVjvjDU0xZFpf9x07jzVbgUUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREHB2sOByIAjwA-sg

The DWC3 core driver reads the "usb-psy-name" string property
(drivers/usb/dwc3/core.c, dwc3_get_usb_power_supply():
device_property_read_string("usb-psy-name")) to find the power supply
whose current-limit notifier drives the gadget-side VBUS draw budget
(dwc3_psy_notifier / dwc3_vbus_draw_work).  The binding never declared
it, so a board that names its USB power supply (e.g. "qcom-battmgr-usb"
on Qualcomm pmic-glink platforms) fails dtbs_check with
"'usb-psy-name' ... is not of type 'object', 'integer', 'array', ..."
once the vendor binding's unevaluatedProperties: false applies.

Declare it as a string in snps,dwc3-common.yaml, next to the other
core-consumed properties.  No DT or driver change; purely a
binding-completeness fix.

Found while auditing a board that enables qcom,sm8750-dwc3
(usb@a600000: usb-psy-name = "qcom-battmgr-usb").

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---

*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and ran the gates recorded in the send report; the design decisions and
any errors are the author's.

diff --git a/Documentation/devicetree/bindings/usb/snps,dwc3-common.yaml b/Documentation/devicetree/bindings/usb/snps,dwc3-common.yaml
index 6c0b8b6538246..da2bd649f62e1 100644
--- a/Documentation/devicetree/bindings/usb/snps,dwc3-common.yaml
+++ b/Documentation/devicetree/bindings/usb/snps,dwc3-common.yaml
@@ -418,6 +418,12 @@ properties:
         $ref: /schemas/graph.yaml#/properties/port
         description: Super Speed (SS) data bus.
 
+  usb-psy-name:
+    $ref: /schemas/types.yaml#/definitions/string
+    description:
+      Name of the power supply to track for the gadget VBUS draw current
+      limit, as consumed by the DWC3 core driver.
+
   wakeup-source:
     $ref: /schemas/types.yaml#/definitions/flag
     description:

