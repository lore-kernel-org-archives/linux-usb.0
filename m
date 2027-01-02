Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.207.22.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798878742;
	b=lxYcTMFMvPvAh75ROGZb886ARxcLrpTTVd8PCiKXKK2dXqo83mmvfLEFigij3mawikHX
	 EeXwHEsYU8DMASFUC3wQ43RKL7Rk6bngATlmzc9VOq/dh8JyWRhkeQ6JXi4UD2T+hU7bz
	 DL/IsBxZ26CbjnmXuBWta9+W5GJWvKl4dXIhS7tE3Tz1KgceQjGRkIyKdSnTDslpzgJpD
	 OplpCWguI9QxhGs3EGSasG8aagiKKcEY2VhJUeRZh/5wAMf9+TB2knS4kEiVuv8aLcUc5
	 xEf6YmRGNn40LxxtJtTxRFQfJ3cr7YXmib+6PtTXv7Xw4Hj4QGDKwtdv0d+snCEirHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798878742;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=UFKqP9R4M1CdFTu9QpPs5crxIshGb6Hx0wdLKW/wmqI=;
	b=sNJ/EGkKwmklVxtz4yCNt5bzAJM5O/hfdGClikbU5ipjyN6P/pxW8tmxuAhYuOWhjzTR
	 llr9d19EKZyLD4K32BlZaWAltg6y0Vu7UFoHBL0c2QGUa9p6B2F/dX0ErOmn9pws3LHdT
	 d48nuZLNbRfWhz/9YCIQ96C6ZV0H7A6iyxJini5rW94x0D7WuuHyDiiyJ/85+UDwE4VGT
	 oq/hWsgmVoRLiw7baAVI2CeyX5afu6EmxqV7TaoevxT+R+vVeQYuCAK+dZ3dMVYcEqF9D
	 FgTZ/Wv/QOShzl9vOLrvhJbWemw7pUuxeJugeuT4cIz7yRthPA4x7V9JSGK2ADXVMEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.spacemit.com;
	spf=none smtp.mailfrom=linux.spacemit.com;
	dkim=pass header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=WJK0Uw6i;
	arc=none smtp.remote-ip=54.207.22.56
Received: from smtpbgbr2.qq.com (smtpbgbr2.qq.com [54.207.22.56])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6B6C606A31F;
	Sat,  2 Jan 2027 08:32:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6B6C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=WJK0Uw6i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1798878726;
	bh=UFKqP9R4M1CdFTu9QpPs5crxIshGb6Hx0wdLKW/wmqI=;
	h=From:Date:Subject:MIME-Version:Message-Id:To;
	b=WJK0Uw6iylhWGO4VeoNtZu2chHQkHiQpWe7s13gIL8jLs1IW4X4R5u/pKw3/H/d/8
	 vBC6VG+YRro2FKXK7g/71AHqvjg+rNmZWKvSCVZ+h56uicoa5/zV8PwynUUCuXD1hT
	 dgOnKFIz7tKL4EhaYfGyPg/L6K0WrXpQfG8DaecY=
X-QQ-mid: zesmtpgz3t1798878721t2b6c7d98
X-QQ-Originating-IP: jtJH0RDpRHkh6cW2Gqt1KWmr/Ge7av0RSxByd1xin/E=
Received: from LT-PANJUNZHONG.dc.com ( [120.237.158.181])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sat, 02 Jan 2027 16:31:59 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 18250804215448002171
EX-QQ-RecipientCnt: 15
From: Junzhong Pan <panjunzhong@linux.spacemit.com>
Date: Sat, 02 Jan 2027 16:31:59 +0800
Subject: [PATCH v7] dt-bindings: usb: ci-hdrc-usb2: add spacemit,k1-usb2
 compatible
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
Content-Transfer-Encoding: 7bit
Message-Id: <20270102-b4-spacemit-k1-usb2-v7-1-f9ff536be813@linux.spacemit.com>
X-B4-Tracking: v=1; b=H4sIAP61OGsC/33OTW7DIBAF4KtErEsEA5iZrHqPqgvMT4Pa2JFJr
 FSR714SqU0Wpss3mvnmXVmJU46F7TZXNsU5lzwONdiXDfN7N3xEnkPNDAR0AiXwXvNydD4e8ol
 /Sn4uPXCyLiQPqIJBVi+PU0z5clff3mve53Iap+/7k1nepv97s+SCJ0CfgKIB6F+/8nC+bH8Xt
 348sBs8wwMjgesY3DBhlYaUnDCyiaknDOw6pirmoxVkkDqhqInpP0wKQeuYrhgEwmgU6ECuiZk
 HJmWjmamYAa8QyHvXtZt1z1ijWVcx7ciFgBot4Cq2LMsPx8QwaEACAAA=
X-Change-ID: 20260812-b4-spacemit-k1-usb2-97adfc283d58
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Xu Yang <xu.yang_2@nxp.com>, 
 Peng Fan <peng.fan@nxp.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Peter Chen <peter.chen@kernel.org>, linux-usb@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Yixun Lan <dlan@kernel.org>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>, spacemit@lists.linux.dev, 
 linux-riscv@lists.infradead.org, 
 Junzhong Pan <panjunzhong@linux.spacemit.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798878720; l=4047;
 i=panjunzhong@linux.spacemit.com; s=20260306; h=from:subject:message-id;
 bh=c+BOjCdTPJDRk92mbVmG0twmATESR/SRvviJyBEqOfA=;
 b=Jw/DIo5Mcl7PCblDn8qlP0i2iHFEKrPfrndxV1TfQD3Coa3cTsXO1nRdDAxrxrFcgWeSatx3S
 LIRRBa4dJR5BF3ObbqL1RkSRhY35yiEuZeSbxM0lbWql7wpqGXgfeyE
X-Developer-Key: i=panjunzhong@linux.spacemit.com; a=ed25519;
 pk=bY08BOg2T9H93/jG8fEE/tVmdXoQQMp9M2rtzPFoyJg=
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz5b-2
X-QQ-XMAILINFO: MWhzLeamdMexGXw/1LtXp4u2tuOX5FF6pmrA4TZF9gbeimkUFXLWuBcD
	mWsRAM4lC3nXXmKRW2wRzHjLDTF8K47mZlYM3gnT9zsAmuP8uADKHnD5KB485bnQmLahCWR
	yuagyMyVschu2x0FLCVN+GsKaQj0cDfxj5JCYBr0dHzOI3d8XTMmt/LdiHOaRfHi6nclWXv
	DhiYPpMDwT9Blt/2teQ2BxBxymc9Z5QiyJQ1ENtlz6D52MR0EFJulRGZaIjx2ELHkewTuvp
	x0UfLkKQK1E5eibdC1Qr9ud+6iwz6b+XONotXFsbt+lBYaaP+EKUs7bVGPmCZ/dX0b5WAQy
	DNwL5HqrFFYJ2QCF2ozpbEp2sqSieI68X3ySmNUmuLg4zlcdxXmJwZ/hlsgixUi8rJnqp6q
	3Z++G9Eho9lxogLLUvDoLHs+x3l0WeC8yJcN/JBdqDXIAS6q0GpcvLMVlinE1hheRRjqp86
	CNMLVE3ChtOxDBou5baMgidstIfB9hXIrH5Ofprs6A8yPUXfgv8+LVVZniFyVsoRGL2KDkQ
	rqWdPfC0jzNu1ZClVHkX9w1Ya15zaT3piUj980Pyas7rzWzR7vZQd/dJx4Ro2VKlxFOU6IL
	FgKq5YRhyaiCTTAftryvkeEYMEpEhEgawjubxn1pgYOaeICqjfUlSv27QGXgGp4U4GLuMsE
	dJ+bFzbWtYIrHGCDQiW/njO8B9fIO+nF+9uHzg2REQ5bxr15OWPOrnbKGnxo2DtzEDlkLc8
	1jCGET5X5h1VShELUyNOuLyLJkEzl26bXgF3LYXj0U8LdCT5XwtqeK43LwgBjpNf3GFp7Uf
	zvpSzHR5iATI8RvzTBZOIXwzTq3EvFU3wcokCsvviIA+LDU636UwRwRUJf8cNv9M/WM4rdh
	wAqMip+1tkU7F06D18kFwXMceECVCOMp+dNlGCTDHvARTvWrPj0SLbqO5NTP9CA2gacnkZP
	e75RU2oU54tfWB8b2po40ZW4gYsu7GFOdqRUSfFy5P71j/YpdVNvLXJxbXfiQCfxekcuvPj
	14f43vqjpKkTZB8PUBATk7jLCbJQsCiTgqKn7rFAFqKMIMsYIzpvGPYhpCUlMNoytbJGjcJ
	GvzPg0QgQO6LB6K7UiXnAKNKXDPLf3ihgTT6aNTIJNXWxekQ4QJumDxx2OKJnlGQzq5FA9b
	GZ+Sb7qv9g7of0xOT7J1zRKr5A==
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
X-QQ-RECHKSPAM: 0

The USB2.0 controller on the SpacemiT K1 SoC is dual-role capable but
has no internal OTG registers, this requires flags which disable
related features set in platform data. Add a compatible string to match
the platform data.

Chipidea USB2 Controller on SpacemiT K1 requires 1 clock and 1 reset to
work, add constraints for it.

Signed-off-by: Junzhong Pan <panjunzhong@linux.spacemit.com>
---
The SpacemiT K1 SoC has two USB2.0 controllers, one has Dual-Role
support, but the hardware has no internal OTG registers, the other is
Host only. These controllers are compatible with Chipidea USB2 driver
with some flags set and reset control support.

This series is based on 7.4.

The driver patches have already been merged into the usb-next branch of
Greg's usb tree (https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/usb.git),
so this revision only contains the dt-binding.
---
Changes in v7:
- rebase on 7.4
- drop the driver patches which are merged into the usb-next branch
  of Greg's usb tree
- dt-bindings: add the clock-names constraint and drop the redundant resets
  minItems for spacemit,k1-usb2
- drop the tags from the binding patch, the binding has changed since they
  were given
- Link to v6: https://lore.kernel.org/r/20261119-b4-spacemit-k1-usb2-v6-0-4a9add848728@linux.spacemit.com

Changes in v6:
- split the devicetree and defconfig patches out into separate series
- rebase on 7.4-rc3 to pick up the devm_kmalloc_obj() treewide, which avoids
  a conflict in ci_hdrc_usb2.c
- Link to v5: https://lore.kernel.org/r/20261117-b4-spacemit-k1-usb2-v5-0-52c3829cca69@linux.spacemit.com

Changes in v5:
- rebase on 7.4-rc1
- drop the ci_hdrc_usb2_priv struct as sashiko suggested
- Link to v4: https://lore.kernel.org/r/20261009-b4-spacemit-k1-usb2-v4-0-2d98e5324d9a@linux.spacemit.com

Changes in v4:
- drop irrelevant Tested-by tags collected by b4
- collect Reviewd-by from Yixun
- Link to v3: https://lore.kernel.org/r/20260927-b4-spacemit-k1-usb2-v3-0-ce7095896039@linux.spacemit.com

Changes in v3:
- collect tags
- merge the two dt-binding commits
- use local variables when acquiring devm managed clock/reset
- drop manual clk_disable_unprepare() from the remove path
- enable related drivers as modules in defconfig
- Link to v2: https://lore.kernel.org/r/20260908-b4-spacemit-k1-usb2-v2-0-f07342ffa051@linux.spacemit.com

Changes in v2:
- rebase on 7.3-rc1 and collect tags
- reorder the usbphy and usb nodes in k1-bananapi-f3
- add constraint for spacemit,k1-usb2 in dt-binding
- add OrangePi RV2 device-tree change
- use devm_clk_get_optional_enabled() for driver according to sashiko's advice
- Link to v1: https://lore.kernel.org/r/20260812-b4-spacemit-k1-usb2-v1-0-f28cf29e522b@linux.spacemit.com
---
 Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml b/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml
index 620b564914d4..31e570ca2000 100644
--- a/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml
+++ b/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml
@@ -25,6 +25,7 @@ properties:
           - nvidia,tegra124-udc
           - nxp,s32g2-usb
           - qcom,ci-hdrc
+          - spacemit,k1-usb2
       - items:
           - enum:
               - nvidia,tegra114-ehci
@@ -113,6 +114,20 @@ allOf:
           maxItems: 2
         clock-names:
           maxItems: 2
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: spacemit,k1-usb2
+    then:
+      properties:
+        clocks:
+          maxItems: 1
+        clock-names:
+          maxItems: 1
+      required:
+        - clocks
+        - resets
 
 unevaluatedProperties: false
 

---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20260812-b4-spacemit-k1-usb2-97adfc283d58

Best regards,
-- 
Junzhong Pan <panjunzhong@linux.spacemit.com>

