Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795937449;
	b=Yho9yE/0e9FjsInN+uqRb00ptMk+gGg1hUddsIGPne3xK9w0gUDa+HQ08Kq1SfJWXYnY
	 mhxaVCdBugm7eAJz9kizZUGSIMuO0Gs6skrE9ENeQ8UlQ9PlJNOSkbjHXqxwfKr1FfQJO
	 JoxUooLBd0/u0LyanU8nRJ8mZ9SGyDdjSMsxw8fTnfNtKTuNRUWNfKWdT/SQniqTO3MkW
	 N3sY6s+Z8WdMQzQsQuifpa+k5zvBtav4G4wB767D2DvYpRFJYV7YN1aDAdgLHbiv+p5+n
	 AQCH+lxVjGEezVdIliEKM85VGUzWX8WLGxfXwXdcV8JlQVRQWFz7c+kZRBh5WxTw4Cg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795937449;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fnLOBr4qzMBQWeyb+UdSem2kjA7ty3e08QSO6rv6dZU=;
	b=W6TwHLeylAaobUDJru+Tag3loSeiThemHfHVVHvrb2VeoZH2kh5mpd97aCsbEqOgpFxL
	 d7Qqovdtn5IW2cwQsT1piJ0OkkFYB/gwFoGRDkmCfiP2UnOPUmQ/8b36CXRt9XJvQk0fi
	 tnmN+/sDuIKg0wk7ED/ERo0XBRcJTxCdH4WOv5h888iGzjLCVRWnPE8mTI1uMO6nGLZfZ
	 owUJjCFk6PGzQsPmoxcOh65YOgZWbLrLZ4rC0q+lPRLUXgQJMyJ8LpY96eI/dAFzslTJV
	 4S0T7vowZAaQ8CPc3SuNXyIeE50180w/QM66LPSKZrnwMZYq2QFAKCHAD3NG2l1L6EQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NSGCeBpQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B24DC606A31C
	for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 07:30:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NSGCeBpQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795937449;
	b=gKgpGBy3AUsS542GKl0CZJ5ugMXYk4TvcCvOQn2D1LL6nz+FL/hX41oHUsXadXUAG3vz
	 loqKAHiFK6XJTxwrMCCk1JRc4pdq7rfgpaDN7t4dorBPH2ES3WXG8y93USYLWl6MMAu/h
	 oW2q45UusF5tsJ1PHG2dcQjOFrMpWzAMx0KlAUxi1OCDeZtUQjuWVHhJm8HTLgrtDdSyt
	 SW6DuyKDCWBEijSKGpJt62onEyIOMVP0Yz1H193YXIYcfTL5vKYv7Q1q0rZAzCniKFVti
	 kqiKVMJw3KLK7nR67t/gXhelbCxLB8wog+KlzSrvN4JaiLYQAjlfSryx6oOj17m+EdA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795937449;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fnLOBr4qzMBQWeyb+UdSem2kjA7ty3e08QSO6rv6dZU=;
	b=bjTCkzVNJpOv/lE3sxmmEsoPtMIBPTOUZh5oFHATDEC+ZuYi2bwc0AzpGBwxY5L2Q+BQ
	 kpDwzcHFbfyhvYnWDbm89TN3icJE6e0fMhEH2rKPgHTwvsK8Caokyyul8BMQvhOPgxHnv
	 VBryc60DEpnOby4eD0Z7bZVgjZYuyrLylIaUepQvLQ4l6bvplGrz7SHDIw3ynwJvEWD/Z
	 KeLU85Hj27McoZGQkN7kS6pf6rYc8uiMm9gKYkSH8M4oa2CAZJ6NBTwWMX/4UjDFz+u7v
	 1PrclYnbXOFuQS1cnd27SYCVZMt/3qJxAuK7OkbCbWivYNK+9qMpVPcL4zys0PB81aw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 85D921F00924;
	Sun, 29 Nov 2026 07:30:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795937449;
	bh=fnLOBr4qzMBQWeyb+UdSem2kjA7ty3e08QSO6rv6dZU=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=NSGCeBpQcrRdGfg/6d6ltx7klK6daw57nm3deq00PRJ5SSvpa2Kc7X3ZeKO5TYYhf
	 aqrhnoguHo+/OKNrxMeNJ64AyG9sDvrUB7NPaS90g+KzouC3zf/3ylmXbvi8YTUJCI
	 6Ozt2ltiW9wYCtCuVR5PYmPtknfg3rO7PYwWOVweP0gAx9+kHXzmNORJroPFPi1eAH
	 W0rEo20P84F2jpuERJJDolZxgQY1Ku9rvFfrh5zW8bUIahg+FRZsEkzRiu/8yXSdjQ
	 ljKM+RPAQKl4TN7nLxOBHak8qjWyY3bidjFjd752e7P/0SJ3bIr6qZapnoW5dRhxhe
	 ty+04/0Q251ug==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 13A2A4E390;
	Sun, 29 Nov 2026 07:30:46 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Sun, 29 Nov 2026 11:30:44 +0400
Subject: [PATCH] usb: dwc3: meson-g12a: disable the OTG ID interrupt at
 unbind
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
Message-Id: <20261129-s2p-d88-v1-1-8cdfa0ca7bf8@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyw5AMBCF4VeRWWvSS1LlVcSCGowF0kEkjXdXL
 L/kPycCYyBkqLIIAU9iWpcElWfgp3YZUVCfDFpqq5QuBetN9M6JVhlbDEZKlA5SvQUc6Pqe6uY
 3H92Mfn/ncN8PsTpyFGsAAAA=
X-Change-ID: 20261129-s2p-d88-a1367f300e08
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Felipe Balbi <felipe.balbi@linux.intel.com>
Cc: linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795937445; l=2009;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=dZQTfd0ENmE8zZuYo6NS8naSA85CDEX7IkTIpQamUZI=;
 b=iVjNK0Fc9wSyJSSyqo+HwybXquACvCP3hjYWI73e1x+L3FXXgqh2AYWhC3aLS2RARMI+oodZ9
 v5pI8xA5by5DDPk4ykitx+Mjlczh7J0ecPeEz09a3iHykqQtIcJn/Ii
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

The OTG ID interrupt is requested with devm and is only freed after
dwc3_meson_g12a_remove() returns, but remove() already powers off and
exits the PHYs and disables the glue clocks. An ID pin change in that
window runs dwc3_meson_g12a_irq_thread(), which switches the PHY mode
on PHYs that were exited and writes the glue registers with the clocks
off.

Keep the interrupt number and disable the interrupt at the start of
remove().

Fixes: f90db10779ad ("usb: dwc3: meson-g12a: Add support for IRQ based OTG switching")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
Found by checks derived from the spec2patch kernel API specifications,
with the help of an AI coding assistant (Claude); I reviewed the
analysis and the fix.
---
 drivers/usb/dwc3/dwc3-meson-g12a.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/usb/dwc3/dwc3-meson-g12a.c b/drivers/usb/dwc3/dwc3-meson-g12a.c
index ca07e813fd64..e05923cb94d9 100644
--- a/drivers/usb/dwc3/dwc3-meson-g12a.c
+++ b/drivers/usb/dwc3/dwc3-meson-g12a.c
@@ -255,6 +255,7 @@ struct dwc3_meson_g12a {
 	struct phy		*phys[PHY_COUNT];
 	enum usb_dr_mode	otg_mode;
 	enum phy_mode		otg_phy_mode;
+	int			otg_irq;
 	unsigned int		usb2_ports;
 	unsigned int		usb3_ports;
 	struct regulator	*vbus;
@@ -596,6 +597,7 @@ static int dwc3_meson_g12a_otg_init(struct platform_device *pdev,
 						IRQF_ONESHOT, pdev->name, priv);
 		if (ret)
 			return ret;
+		priv->otg_irq = irq;
 	}
 
 	/* Setup OTG mode corresponding to the ID pin */
@@ -835,6 +837,9 @@ static void dwc3_meson_g12a_remove(struct platform_device *pdev)
 	struct device *dev = &pdev->dev;
 	int i;
 
+	if (priv->otg_irq)
+		disable_irq(priv->otg_irq);
+
 	usb_role_switch_unregister(priv->role_switch);
 
 	put_device(priv->switch_desc.udc);

---
base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
change-id: 20261129-s2p-d88-a1367f300e08

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


