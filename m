Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796167147;
	b=njiyr53G1cAg4jXtCToDjtK7eI0Ox5uIqqXc6OiIokp1aZ63Sqq557EALWxnd3jkI9ef
	 UJ/u0G2o3ftQC0otB8WSXcH5MLtScAMozEY+zMo8R3W5oITqz8FqApUn+IE0ORg4BVenV
	 CnjaE12k0h4D4JHLMV/d/SAp3+PLjqWMLt0Wl4YpxD1EQ6U2W6EfMzP+cbW2yZhvp10rs
	 sctpSg97I8IMw2nwR35Xlgzej6RhduScS1I2B2oMsR9VB7H92cg/sd9eCfNVkcezHNTvt
	 78Qy43aqYWQV0LMw3nozeti5MvI70MGDPmucJWjqBGKfmHmkklb15PK+0c32evdWntw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167147;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WyZvTUk4eNN7oCHnld1oG1RQEZcnNemfLQ8BcO/i1bo=;
	b=VJnlg524etHGYRMd2HKyQL2nZa/Vv9FpZ2abvvtsbkixc3Yghb1dvcfs6YwMVBWTdWTQ
	 O6yqIAs23zycnenR8xkDMG4behD2LlHoy4E7POzQI+CtuZ02NuIXHmkWXS4tqkBd7rAIm
	 2TxqR1Rq9C5/yDf+mArNupjB8MFCqPWVjWJMEoY29/W+u2IsF3TdihqJVhlHLyoG/97X6
	 CUTjFOnTaxwclqXo30BB/oXH35sgXmIrBqTMBbe1Pq8Z0dAKfx0meNtvPhUFX9W9aVSUb
	 xHwYlQTsy/NOUafx8Bm4mi3nNLD6WS+7VVZQI74BocUvd2WJNIqaHiV9NB9w268CMkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=En4CXMkM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0559606A31A
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 23:19:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=En4CXMkM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796167147;
	b=2nh4lsJrlG6xcOUpXh+qVYo54q38GTIidtuCtPbtxfejZ560M0K0oWv4TnkxRG8zvLqg
	 2LT0QV8DYG3sogKAt6Fcq9Is2g0Gc+3MD2VaUfEQKy0zeGA4hFOxkCIu5dA/Wu76qOoRH
	 UNxgTTVtPE8MAvgsxuYQ8E/nxpgFsc9nv4WdhG298TVWz+ig1Hx8aPJSh2/Ox/MIR5Hp6
	 7BOIf8QMI1NNk3OY4ZbL6vorx7m6LSAE+Opa9p2FqCHWeTwd40CY330veoqDyMXEjLgTr
	 J1O7zj/L73oy+cJcOCVa8tLYAaEVfre+zVr3iaX/FYM+P5vnaBJIz4oR9sPJCJbBQRw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796167147;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WyZvTUk4eNN7oCHnld1oG1RQEZcnNemfLQ8BcO/i1bo=;
	b=WfdpgKEwGLGTZ9blUP22w2PWxuyItWfWhOgPkSLyCZKRItMh4FCMK4b/AoPsAXB+U2BU
	 kMfx2EaK8o72MF4xmGsCD/gWmxLEzVh5bA7hjyHGf+RPf00FnjDS84WWxxexT5FouSjMa
	 Z7m5QDeQZ02SNEMzvea0PRWH4uxeTxf1MC4ZQcFdtp5wGwc3GrbBtuGbTHEfCTm36mRR1
	 9o45Mdrdr79oeW98D2ENGpfs2dLds2HEkak9IPdIczaU+vvmbLAJKhi0M3jN0FAuLhMTQ
	 iJ6AjhyMu6Kymi5Y/11FjhgT62QRcBK6aFrj8Hx2/PB9+G8UmpA6rZ/OZs5MCIuQJCw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 68A861F000C1;
	Tue,  1 Dec 2026 23:19:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796167147;
	bh=WyZvTUk4eNN7oCHnld1oG1RQEZcnNemfLQ8BcO/i1bo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=En4CXMkMH2DxW6s5FVMtzSOJWk8uSDKRRh+cY5ZHg6vpfQfPn42N7DTcSeQjYLMHC
	 Ni8iVrfrd9iZarL8mXJd2P39T9fOxkAZ6rTUQeWn9RswFeo+wbeqHIlvGuWRuS8nzo
	 CgM4BTNtgXly3TVKQzAyK2OS/i9gsSvjwerp/cwiAaG3DTN8PYPK7ekMCaycF+MhAk
	 9VVk+5DKt5kljNEjDbrGkN8kOjkbWxariS1bx6opjXmwYT3uy6BKjRTvwCm+NyrJaU
	 IXU2dQXnx9Vo1/iPcaV1ckISg4IrRsp05op4hWzdtL8YPl7ESV7gns1oz8FWHPeUEf
	 WeRJlAjM+4AKg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BBCD44F152;
	Tue,  1 Dec 2026 23:19:04 +0000 (UTC)
From: =?utf-8?q?Petr_Krac=C3=ADk_via_B4_Relay?= <devnull+petrkr.petrkr.net@kernel.org>
Date: Wed, 02 Dec 2026 00:18:58 +0100
Subject: [PATCH] usb: cdc-acm: Restore CAP_BRK functionality to CH9102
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
Message-Id: <20261202-fix-ch9102-break-v1-1-ff254915e57d@petrkr.net>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWM2w5AMBBEf0X2WZNWqMuviAetxZIgLSKR/rvFy
 2ROMnNu8OgIPVTRDQ5P8rQuDCqOwI7tMqCgjhkSmWjFIXq6hB1LxdU4bGeRG5sanRWpzDTwbXP
 Im09ZNz/7w0xo99cDITzEb9wFdAAAAA==
X-Change-ID: 20261202-fix-ch9102-break-7bc4b6584056
To: Oliver Neukum <oneukum@suse.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Marc Zyngier <maz@kernel.org>, linux-usb@vger.kernel.org, 
 stable@kernel.org, =?utf-8?q?Petr_Krac=C3=ADk?= <petrkr@petrkr.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1301; i=petrkr@petrkr.net;
 h=from:subject:message-id;
 bh=dgHrQOjtFoiiud4Nzrhdxhe0yKj1Xj4Q6lul7VA+Dsw=;
 b=owGbwMvMwCGcmL3AsYG1kZfxtFoSQzZ/6FMWjhkNU1u6nI2mp7PXFHx+yLbXkSk+8PmzF+f84
 n71eS7oKGVhEOZgkBVTZNm2Q3Pari7n+bOv1xjBzGFlAhnCwMUpABM585Dhf9mjuFt297Y4fdKc
 WLyq6aThnNOLo5fcu7/d2ezrCfaPwg0M/7M1NthYPY75eO9PRdLhQ2qn7wkKc3ivvrH9tYP+Uaf
 2xB0A
X-Developer-Key: i=petrkr@petrkr.net; a=openpgp;
 fpr=B6B82996BA8A439F9BD77C32616BA0418005810D
X-Endpoint-Received: by B4 Relay for petrkr@petrkr.net/default with
 auth_id=1672
X-Original-From: =?utf-8?q?Petr_Krac=C3=ADk?= <petrkr@petrkr.net>
Reply-To: petrkr@petrkr.net
Content-Transfer-Encoding: 8bit

From: Petr Kracík <petrkr@petrkr.net>

Like the CH343, the CH9102 (1a86:55d4) does not advertise
CAP_BRK. Apply the existing MISSING_CAP_BRK quirk to restore
communication with DS2480B 1-Wire adapters.

Tested successfully with DigiTemp and OWServer on Linux 6.12.117.

Fixes: 66aad7d8d3ec5 ("usb: cdc-acm: return correct error code on unsupported break")
Cc: stable@kernel.org

Signed-off-by: Petr Kracík <petrkr@petrkr.net>
---
 drivers/usb/class/cdc-acm.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/class/cdc-acm.c b/drivers/usb/class/cdc-acm.c
index 4a0c7806fc0b..bae3b737dd59 100644
--- a/drivers/usb/class/cdc-acm.c
+++ b/drivers/usb/class/cdc-acm.c
@@ -2072,8 +2072,9 @@ static const struct usb_device_id acm_ids[] = {
 	.driver_info = IGNORE_DEVICE,
 	},
 
-	/* CH343 supports CAP_BRK, but doesn't advertise it */
+	/* CH343 and CH9102 support CAP_BRK, but don't advertise it */
 	{ USB_DEVICE(0x1a86, 0x55d3), .driver_info = MISSING_CAP_BRK, },
+	{ USB_DEVICE(0x1a86, 0x55d4), .driver_info = MISSING_CAP_BRK, },
 
 	/*
 	 * Lenovo Yoga Book 9 14IAH10 (83KJ) — INGENIC 17EF:6161 touchscreen

---
base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790
change-id: 20261202-fix-ch9102-break-7bc4b6584056

Best regards,
--  
Petr Kracík <petrkr@petrkr.net>


