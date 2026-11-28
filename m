Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795904467;
	b=F58sjpwh/P5grJvNTNZC/9QFQS5ZAziXap0GmDCZ2QtKCCXC246Wufw8Io+F/jXEg6P+
	 UBc16Sqfr/vhraE7DFdftA08f1n/xSoXfnGuyK+wkIOAp8gjnB/H+WJ6Ui3E06WbIq77q
	 q0qq1yiWBfAgYwqwmyS2vljKdSuCyh2q2gdueI6GLIMTRoJUks0Ezj6h0A152F7RAgVEM
	 2Frg9Labevt9OaDS2j5XH+/sLNRnZyjlV966KwgKGyIPi4tMyebnzR0gxiYAUHUcHXsvM
	 7OtdihFg/1tXxapj330QOfrQzQml1zMChFx7O+0Y8+IcKXqphGBvFRk0U/GoG1A+6CA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795904467;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bWcsdSS/FfaNEN5p2zErP2jYupmZRR734CPgVvGCr50=;
	b=IMqp1u398g962QxX2FWXjwd+9LJvl5R/4qGDSBSA2rz/dw4QQzsTbkE00L3DSbi81R/v
	 0EG1sO4Iiap6QaPNefEuPgRJnWQM5s9HEbInuU4Ei43somlX4LJe9wwvN9nqyqv9Gtlfd
	 Ye0NRGRxP13N5MfmK6aWFKfXN93rd4Ewq8t1rp3OveILcIlr/4vda83t25m4lbHULvBg3
	 VjW6oDywDlMmsra374mPAnp07ntu3n5ck3Rp4Twq9lwD7CFoPGvWEtGCvqWCpEv8JL+eB
	 Pan5xng4uByUMi07BbyVgVObkCkgOFLkKoWCzAOglvTstHPIvBMQmvbsFkMvfQiqg2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AqHYpPfR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAFC8606A331;
	Sat, 28 Nov 2026 22:21:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AqHYpPfR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795904467;
	b=fyMQi23p1pgzEOkqKWPFFAO/tKoySsyDHTJ0qFxT0rowByvc84Gr0NSyWwka1sKrB0+1
	 mdH31fmgpWS1D+7G6ZKdJMTUbnBXkluwHCT59SRcoi044ZQEJblkaeXwpYHlN+uuejiRy
	 2tuhrh0INYbbYmz+FT+K9ehPFqiPnDtUNrLxCvgg6kkdGEwRp1UiHVlTMAZBJrHvwIsuE
	 nPNcMfjZ60x1TR//xRtIJNkjHJwFLvCrWIY3haPdxj/UvMt8372SAnc2n4nSOjvQ4O5AC
	 uKwrYnr2fyY8Z81P2Ciss2W28nCTAl1miirShHK7QTV0tebsNXB9rVCq9eAxEzfl6WQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795904467;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bWcsdSS/FfaNEN5p2zErP2jYupmZRR734CPgVvGCr50=;
	b=LofOdYjdqY/cIPIyLzAqJeqrLPQ1nB/j0K7YpOR0Ni+70KPC//+s66F0gbVaiyWC+0gp
	 QGoTjp7dBsK9sjLWA600nxa0ywRc6VxSLyeSlesh134qKeiFm5JqcKKsfnuuXf8qNVXKZ
	 89tnF2ZW4WeaHrjhzNgBkBxwauUuehpTRlMp/zv0NJWkPefeCC6atFrXApYcDnmf8GVRe
	 3hRtJlyLCV4ezLiN6pDPPUt9PXUdY270F9AkAgNdaWiSJqI+oVLcO/Cokiwe73GecOIIH
	 C9JxQaiRcyXhkBSr9Y+ypQTRgrCrpb0B5kIqaBX06uul6DIiIeSZA25WO2eBVEgI7Tg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A0CCD1F0089B;
	Sat, 28 Nov 2026 22:21:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795904467;
	bh=bWcsdSS/FfaNEN5p2zErP2jYupmZRR734CPgVvGCr50=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=AqHYpPfR9P1AI0pstxphGrM3/rcLzQLNT2vly6wiQMxHspaSaHEOWZqglASFg49Tn
	 q/zCNdr0pQzVLYAhnCUz7Enkxi9OgihGP+pvr6lhktxVlccNItJ2TKuuWzk3PZFC5v
	 TNwJzoCqcqcdwOZo4SG/XEBAwwDiAHXdeUU52ah4LMgwrzyQtEKe83CEN8pfwSdszk
	 2bAzuIGL8uPmm4uPZTfBsg3Gq9vUzBRA2J+sTjKx74qLZwbrztvsPkVcDwzetZE7ha
	 WOTIDWDWFEq9+OPPRmrROHwNABDoyn/LjRf3vR5ryIcSIXaOV0d9Eh6x16l766d/xQ
	 6wH5fBAeu/l5g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2DE5B4E281;
	Sat, 28 Nov 2026 22:21:06 +0000 (UTC)
From: TAKANO Mitsuhiro via B4 Relay <devnull+takano32.gmail.com@kernel.org>
Date: Sat, 28 Nov 2026 22:21:06 +0000
Subject: [PATCH] usb: gadget: aspeed_udc: validate pointers before
 dereferencing in ast_udc_ep_enable()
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
Message-Id: <20261128-b4-aspeed-udc-ep-enable-null-v1-1-26e41e0cd96b@gmail.com>
X-B4-Tracking: v=1; b=H4sIANFTC2sC/yXMQQ7CIBAF0Ks0s3YSwQYbr2JcDPCrGIIExJg0v
 XuxLt/mLVRRAipdhoUKPqGGV+pQh4HcQ9IdHHw36aM2SumJ7chSM+C5ecfIjCQ2glOLkc9mBoz
 IacJIvcgFc/ju/fX2d232Cff+nbSuG7G2meeAAAAA
X-Change-ID: 20261128-b4-aspeed-udc-ep-enable-null-76fee6aa38e4
To: Neal Liu <neal_liu@aspeedtech.com>, Neill Kapron <nkapron@google.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Joel Stanley <joel@jms.id.au>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, 
 Billy Tsai <billy_tsai@aspeedtech.com>, linux-aspeed@lists.ozlabs.org, 
 linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, TAKANO Mitsuhiro <takano32@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795904465; l=2602;
 i=takano32@gmail.com; s=20261128; h=from:subject:message-id;
 bh=hcvHTQ6F2wMbzfbaW5W4RNDZ0gjobLsb675NENMCyVI=;
 b=iZhkV21Yfbx1j7MSGFdvPXTQLi07UpvoM8pSg3LLuRqgXMhIzxERGYTlj6fPzraKlhBB0Eoiz
 abXiQewEZwcCyt9xVmEZ2Ofavc3f0iTdr7GD6k88enkjJIhwCdcwu74
X-Developer-Key: i=takano32@gmail.com; a=ed25519;
 pk=TRagOzwhUH617+mf3t6zOBDec87yxkHafrF76srBcI8=
X-Endpoint-Received: by B4 Relay for takano32@gmail.com/20261128 with
 auth_id=1682
X-Original-From: TAKANO Mitsuhiro <takano32@gmail.com>
Reply-To: takano32@gmail.com
Content-Transfer-Encoding: 7bit

From: TAKANO Mitsuhiro <takano32@gmail.com>

In ast_udc_ep_enable(), desc and ep are dereferenced in local variable
initializers (usb_endpoint_maxp(desc), ep->udc, and usb_endpoint_num(desc))
before checking whether _ep or desc is NULL. In addition, the error path
calls EP_DBG(ep, ...), which dereferences ep->udc and ep->ep.name when
AST_EP_DEBUG is enabled.

Check _ep and desc for NULL first, then derive ep, udc, maxpacket, and
epnum. Since _ep is already verified non-NULL, the redundant !ep check
after container_of() is also removed.

Fixes: 055276c13205 ("usb: gadget: add Aspeed ast2600 udc driver")
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
Verification: compile-tested on x86_64 with CONFIG_COMPILE_TEST=y and
CONFIG_USB_ASPEED_UDC=m (make W=1 drivers/usb/gadget/udc/aspeed_udc.o;
0 warnings) and checked with scripts/checkpatch.pl --strict. Checked
against linux-next (next-20261127) and lore.kernel.org for duplicates.
Not runtime-tested on Aspeed hardware.

The change and the changelog text were produced with an AI coding
assistant (Gemini) working from the tree; I reviewed the diff and the
reasoning, and I am responsible for the submission.
---
 drivers/usb/gadget/udc/aspeed_udc.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/drivers/usb/gadget/udc/aspeed_udc.c b/drivers/usb/gadget/udc/aspeed_udc.c
index 10214232c..38817d99c 100644
--- a/drivers/usb/gadget/udc/aspeed_udc.c
+++ b/drivers/usb/gadget/udc/aspeed_udc.c
@@ -341,16 +341,24 @@ static void ast_udc_stop_activity(struct ast_udc_dev *udc)
 static int ast_udc_ep_enable(struct usb_ep *_ep,
 			     const struct usb_endpoint_descriptor *desc)
 {
-	u16 maxpacket = usb_endpoint_maxp(desc);
-	struct ast_udc_ep *ep = to_ast_ep(_ep);
-	struct ast_udc_dev *udc = ep->udc;
-	u8 epnum = usb_endpoint_num(desc);
+	struct ast_udc_ep *ep;
+	struct ast_udc_dev *udc;
 	unsigned long flags;
 	u32 ep_conf = 0;
+	u16 maxpacket;
+	u8 epnum;
 	u8 dir_in;
 	u8 type;
 
-	if (!_ep || !ep || !desc || desc->bDescriptorType != USB_DT_ENDPOINT ||
+	if (!_ep || !desc)
+		return -EINVAL;
+
+	ep = to_ast_ep(_ep);
+	udc = ep->udc;
+	maxpacket = usb_endpoint_maxp(desc);
+	epnum = usb_endpoint_num(desc);
+
+	if (desc->bDescriptorType != USB_DT_ENDPOINT ||
 	    maxpacket == 0 || maxpacket > ep->ep.maxpacket) {
 		EP_DBG(ep, "Failed, invalid EP enable param\n");
 		return -EINVAL;

---
base-commit: f93eb7cfc4bfa5d46340f360873726e3e77f2365
change-id: 20261128-b4-aspeed-udc-ep-enable-null-76fee6aa38e4

Best regards,
--  
TAKANO Mitsuhiro <takano32@gmail.com>


