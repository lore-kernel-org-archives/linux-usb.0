Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795937206;
	b=h6WwlXZ8LqczT1cbxUjGTYKuaofWWtYT7FUu6cYjClldQ50yIl4TPIOHWHe3ImuM3Fns
	 mrL1dcD/A/xm8CoSr0iAAI6ihFTki0Sxkx6uVDqtZspCUnYWIGJc89k1vpe8PWRfPrmBK
	 sw4h1AxJZEQRfrXf6UEHf2Uf1C4C+6BykU07iyTdrSVsoQyW+av1e4B0y1Z8Mi2r0qLmQ
	 y0A99bE4WwMsi4AWBGtCwyrUZpGax9HAkAwh0jA2TQqqpXhB4GuPJmvVydVbfNWnc0NnH
	 YQ1frWkBaSgo4713wNphH4Ct3h9gmuRq1l5OqbZ8Eg8lgHpGwCDcaD9l4fwvrEifrcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795937206;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YZS8El2hQx2mGDphbZkcuBhqLd8mYA8ykY69+OMxsZs=;
	b=wvA2yrgFvgW0q5ISMYdwNvUrdzUO9zXnHh9rHUwJvOYp5KAvNlgwjsju4wZHoeSZcA3M
	 YYpZEP1pVWZl0KditgmKBDH/rUsoVlm7KoeDdzJP1NqZ5wECq1n6IbhfNDLSz5I+3y7II
	 WoOHKbiHP3XumIWZwIdK9NmjFmUzQ5nUKtogFj3dYtU6dFOHkT23E7VliRV3oqF2WTjZ6
	 quTmJaBcFpLQyd3jXJ6r/CKyGE+5BTLQaGNstXGPPIv1aWqc9IR1hLckSz9oVuoiuXnc8
	 c/sfE7W9S35IfYc1S5hS6Bc8ZJM4ekISRuqMsEs47WM5B88xuzRdB1bkl1QlvVUsYCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=clFI1qSS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF606606A325
	for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 07:26:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=clFI1qSS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795937205;
	b=RKmTzeV1XIKEdd8UnbG2v0lapLOqB7uyTo+zLPPSffHGX8gOAoNPFamyoV50ryQIwwQ1
	 zpExlbMwI/Uc4BP8Qj+GCobw97g3rgwjBHD4JMMuQcKIM4WE2Ajv12nZEK1tEg13j//ub
	 P+ivsoRR+n9jIH5wbUG3xDsEE+zKYjXvyRkG779mwPMj3HsC3c4C4zGGsO96KHSIP7cPe
	 BLhyq5k5p6d4rxfE2PHEVPkJBxPUBzQn5/y1GFRgCTiK2L7n0UUDeRM8g7clfDBAu7BPZ
	 dXoRa9A2jqKCd3j14587iVDJwP7Lgqb7NEVs22wM+e4vfKGJv07C76tHT69EFaagl3g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795937205;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YZS8El2hQx2mGDphbZkcuBhqLd8mYA8ykY69+OMxsZs=;
	b=wAWRpiWXSi+ry0pfhqIbLM3z+Octb+d/QnsVc9dYdpiEJatcmHutR3VZaVPu+LiGQZXv
	 H7/VVPWsYsbKvqRMoLmEib2ex28LH0pgMZZna2VRXoHtix5Z2bvy7hudYw03yvaaP1Rzj
	 3RKa/39+0SZfYaFbMLAKRIPXAIobVqW3/mTPg5NUKRvNbW4TfC8rhQt1Rocf2J+5SOjom
	 eiCLEpMQPqSgA/F9VT0KzQifC7KeQBpZxuYHXLNSgO0BGuqXYCr3odyssKGxkcX8N6BeJ
	 uZ80Qr1pKR28a2enjkCXSP1KyHy9quUz99xU924tAna5zCKmNFkpWoUMMCUptq4sZZA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C7E641F000C1;
	Sun, 29 Nov 2026 07:26:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795937205;
	bh=YZS8El2hQx2mGDphbZkcuBhqLd8mYA8ykY69+OMxsZs=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=clFI1qSScxwXWuslJvNRP/C3/PlA3W/9m2JzAA7oXEcxxukHGLPBsv+9ji5hSF/Xh
	 xrYyNGZDb67iZrc32b8UwPWG3TuTT+U/ZpEAzvy9+pMAaWDOK5tI5u2Ocp9ogUxp3s
	 IxrMpxcG1Kvsp9PZpRzcTyfpowbZKcAFuTuiMo3XZ6hu2yjO0sXIaQ8Itq9Qo9KYmq
	 KZToOyJzZQlMilmo7jch4Ga7vAhtdsMSlQKzB3xztO00JjZ4CJujvptEoYxn+5hrnL
	 vbYp/945XjInOD0HfsGZIG28/ioShHIVUzlOOftvFVDbG8sA262jKi7/H6deiReKDQ
	 5fsCzIRqMWbFA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 552314E382;
	Sun, 29 Nov 2026 07:26:40 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Sun, 29 Nov 2026 11:26:36 +0400
Subject: [PATCH] usb: xhci: Fix runtime PM usage count leak in port
 bandwidth debugfs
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
Message-Id: <20261129-s2p-c11-v1-1-104ac0679b2d@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyw5AQAyF4VeRrk2ilbi9iliMUdQCmSIS8e4Gy
 y/5z7lA2QsrVNEFng9RWeYAjCNwo50HNtIFAyWUIVJplFbjEA2XOdk0LbhwLYR69dzL+T3VzW/
 d24nd9s7hvh9FOeWPawAAAA==
X-Change-ID: 20261129-s2p-c11-e972a338e8cb
To: Mathias Nyman <mathias.nyman@intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Xu Rao <raoxu@uniontech.com>
Cc: Mathias Nyman <mathias.nyman@linux.intel.com>, 
 linux-usb@vger.kernel.org, Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795937199; l=1345;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=W+VlnwoUCWZAv2ef/sNoxKTmzwwG+ivkQWqT4WXTC2c=;
 b=c3I60rK5jCxBEJ4M9vdLTE/MWDhMON9SGvQVCgTU15HTR+HnS8nAmdOCMq/4fULJ9FcKN43bG
 v3Sei1B8S56Aj7uuoRmmprCvJoGm67hRKaJBLSPlB2ZYq0XqYmedvyo
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

xhci_port_bw_show() returns when pm_runtime_get_sync() fails without
dropping the usage count that pm_runtime_get_sync() always takes, so
each failed read of the debugfs file leaks one count.

Use pm_runtime_resume_and_get(), which drops the count on failure.

Fixes: 59d50e53e070 ("usb: xhci: Add debugfs support for xHCI port bandwidth")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
Found by checks derived from the spec2patch kernel API specifications,
with the help of an AI coding assistant (Claude); I reviewed the
analysis and the fix.
---
 drivers/usb/host/xhci-debugfs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/host/xhci-debugfs.c b/drivers/usb/host/xhci-debugfs.c
index 2aa01d99f23d..1fe8387882f6 100644
--- a/drivers/usb/host/xhci-debugfs.c
+++ b/drivers/usb/host/xhci-debugfs.c
@@ -679,7 +679,7 @@ static int xhci_port_bw_show(struct xhci_hcd *xhci, u8 dev_speed,
 	struct usb_hcd			*hcd = xhci_to_hcd(xhci);
 	struct device			*dev = hcd->self.controller;
 
-	ret = pm_runtime_get_sync(dev);
+	ret = pm_runtime_resume_and_get(dev);
 	if (ret < 0)
 		return ret;
 

---
base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
change-id: 20261129-s2p-c11-e972a338e8cb

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


