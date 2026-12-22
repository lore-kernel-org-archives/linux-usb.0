Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797972195;
	b=MNyoEmhyJXFdkPl/UAc1BFSV3oqm15LGzO/ixOMHpNgvgKdjFaVNoJN2XA0ChwoeWrKp
	 8V3ZBCw69VgK8ScE0BXN2zQCI9a1jSfjf9UbRm/BP7T40V24Wxpsalr8ffdj08zY4TviO
	 WKnARZOgl+SrveRb6huOfzHVz1nWvMhlU96LoXZyCYqYupqBSmDuTgG7YDuyltWHriSD7
	 5d8GxauBFnq7ZtOAv8p5DF4P+rPLd/lUQkzHYIlMCMbfXLg7/AJbSc/4Yx1E5PygCUqXH
	 I9wgsI644uhGG1MEjB3bi9pvXQuvcbbGN8cSkLNbyWtBrRo5Jdds6uX5WuG3gNuuLZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972195;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=O1OBVMPRCuU7ZK6kkHLBJweJaHVEXmaYzDOhDMYEttk=;
	b=tQ0zMFm7nm5ChlpbdYrEcwbc1ZKqozNGgzgWrrCTbD/G5ecadvtiBfkonU1k84YPwdpW
	 luklYjtbEddW4dTKY0VVlGRtMJnM92I3u1TMWNQ3lfRLnw3sTrplfoigCXy85c19hRpIp
	 kE59TGzGFQMwHtpH4ULtuNJsfl5of/CVcp69FDG18a/Zc4X3HeWwlEjvo8grfrdxxkZiv
	 BvxqOveFQA+/PxQzSXQ6BqsZirnZMnTrF15Bg9xoXbAFn3FAatRNXz1TKbsX6+tt39E3B
	 dWh3z/K7+Ei8C9TeKjSNBOU18lRbQY5n8YNQQLQVd5RdfFj8+4+0rsLo0O6HlV4QyHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PuA7jgG2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD470606A31A;
	Tue, 22 Dec 2026 20:43:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PuA7jgG2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797972195;
	b=Q4UFfk9dQCuo+yvXSiT3GqIpDV67qmAa5AW6OfS1PvBWk8rhOpozhmgI5O84UIGVh8Ol
	 MbKwnsGerlzxTTs0Jcd6O14+hpTLDSG7Xag7rjvCzLfU7DL3MjPHDXVFs8F6ohe2a703t
	 P/q2KBBQ+gZZUQml+juRrTRqQRc3C3CGkrbmG7WDL3W4FJEXfdQpslPvqkRvZDWiLFauv
	 cmeQA3DdqhYZw+SsPozcwRdVaa1MpL+QNgd3nVrXHRrQ7NvuoItlcQAdBKN6ceMepquyt
	 Odtct5CTIbCUfh7OO0AfA8jHYJJ+mX3vevm4pp2+9uWpoML1q/RQvZISAaXp2OBY3RQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797972195;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=O1OBVMPRCuU7ZK6kkHLBJweJaHVEXmaYzDOhDMYEttk=;
	b=jgKAOBON/oLx98DnfUMC6tw55pyx3kdC+GR4ZSSXcCc3H/qOpoDL7EQNOb3uU8ORQrbn
	 4d5te5mIV1iIh7Sn7rnUx5RreNTETaxfVzu1On5gsHTw4aQWAKZ0dDdCzRfwTLPJcCpXM
	 2NNpmJnyFg69pQIjc8yVUieRlLEKqgncwVtOJimBZwepMLdkDUo7qQmy3yGpEkmKatZAG
	 1jLzPzFx+AseEIyXHaUbGoOjT4o4r0hvnHPyjfupa0zXbp5WRkFFpd5uUw/VTNO/H0geH
	 Tcxp5s6dVDAeFR5IQznKux6PXIwGRzfcRxCkpFnuFIgiZ4dU5Bu5xRga+bwDlCcY34w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2388F1F000D9;
	Tue, 22 Dec 2026 20:43:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797972195;
	bh=O1OBVMPRCuU7ZK6kkHLBJweJaHVEXmaYzDOhDMYEttk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=PuA7jgG28t73SAmS/rO63CmHmTooWf89H+RNE05GPFgIB2MK0p8EEd1OU8lkObMxD
	 Q4RTp/xCIVo2uOKyj3juh6yu5DLY95fuYguIB9v1SJj3TLas9zSqEEp9fy1dE3VRP+
	 VANAYuI9cj7XD7Y/jZIlXSGZSV5+ljSQyvmF/LVwTeSdVjjT7IvTvl1NxgMHBBu5V0
	 fMkVeT/S8bVgAW8kzdnSMaXjjy2pD+XWKn/2v4urbkMXusrUFsHsbglRAntS4f0yFf
	 tWkanaQdSwhq4HbWtftEjs4+ui4jKTKrPPFYpBsDlxay276LvmQwfKeHnj/zhV4ZPx
	 nOURNp1g6ZDwQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 73F5356AAD;
	Tue, 22 Dec 2026 20:43:14 +0000 (UTC)
From: Jens Glathe via B4 Relay <devnull+jens.glathe.oldschoolsolutions.biz@kernel.org>
Date: Tue, 22 Dec 2026 21:43:09 +0100
Subject: [PATCH] usb: dwc3: qcom: Base vbus override on the next role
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
Message-Id: <20261222-usb_dwc3_vbus_override-v1-1-1b4c7948b255@oldschoolsolutions.biz>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MQQqDMBBG4avIrBswE1prr1IkqPlrZ6NlBqMg3
 t3Q5bd47yCDCoxe1UGKLCbLXOBvFY3ffp7gJBUT1/zwzOxWG2LaxhDzsFpcMlQlwTUtnvfGtyk
 EUIl/io/s//G7O88L56YigGgAAAA=
X-Change-ID: 20261222-usb_dwc3_vbus_override-79e85719d33e
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org, 
 Jens Glathe <jens.glathe@oldschoolsolutions.biz>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797972193; l=1874;
 i=jens.glathe@oldschoolsolutions.biz; s=20240919;
 h=from:subject:message-id;
 bh=oxbkMN11Fb+5J0rhWzXuLV8S9FUbxOpAwjMES/qN+Co=;
 b=9jyHj3wmalwDHEkPuus9pYvngQh6eNL9KqavFB0X7vtgS/VrHhiFs4P5vVlkjnqH5mHwIeoiw
 ICAgsXlnF6TDpQEzTBKdkm+gD2fA6Xu8+CHelsULOmWjrKRR7CybtOA
X-Developer-Key: i=jens.glathe@oldschoolsolutions.biz; a=ed25519;
 pk=JcRJqJc/y8LsxOlPakALD3juGfOKmFBWtO+GfELMJVg=
X-Endpoint-Received: by B4 Relay for
 jens.glathe@oldschoolsolutions.biz/20240919 with auth_id=216
X-Original-From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
Reply-To: jens.glathe@oldschoolsolutions.biz
Content-Transfer-Encoding: 7bit

From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>

dwc3_qcom_set_role_notifier() decides whether to set the QSCRATCH vbus
override from the current role instead of the role being entered. Leaving
device mode clears it as intended, but any switch away from host or none
sets it, including none -> host. A dual-role port that enters host mode
through the role switch then runs xHCI with UTMI_OTG_VBUS_VALID,
SW_SESSVLD_SEL and LANE0_PWR_PRESENT forced.

On the X1E001DE devkit with usb_1_ss1 configured as otg, the root hubs
come up on attach but no connect is ever seen on either the USB 2.0 or
the USB 3 port, while the same port works with dr_mode = "host".

Set the override only when entering device mode and clear it for every
other role, which matches what the commit adding the callback describes.

Fixes: 21188e8d6d75 ("usb: dwc3: qcom: Implement glue callbacks to facilitate runtime suspend")
Signed-off-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
---
 drivers/usb/dwc3/dwc3-qcom.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
index d9f7bfcdc0cd3..484b05cf18875 100644
--- a/drivers/usb/dwc3/dwc3-qcom.c
+++ b/drivers/usb/dwc3/dwc3-qcom.c
@@ -653,10 +653,7 @@ static void dwc3_qcom_set_role_notifier(struct dwc3 *dwc, enum usb_role next_rol
 		return;
 	}
 
-	if (qcom->current_role == USB_ROLE_DEVICE)
-		dwc3_qcom_vbus_override_enable(qcom, false);
-	else if (qcom->current_role != USB_ROLE_DEVICE)
-		dwc3_qcom_vbus_override_enable(qcom, true);
+	dwc3_qcom_vbus_override_enable(qcom, next_role == USB_ROLE_DEVICE);
 
 	pm_runtime_mark_last_busy(qcom->dev);
 	pm_runtime_put_sync(qcom->dev);

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261222-usb_dwc3_vbus_override-79e85719d33e

Best regards,
-- 
Jens Glathe <jens.glathe@oldschoolsolutions.biz>


