Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797966326;
	b=3/TBvwFAFd0YoP7mJmt0ORvA+BnDd+UJP3gZZXltEnG1jPs9L4DOYpC4w84lGQn/MAFx
	 KGdWdZQ1Hl6gO+f15DEjTYlkirTOQndd7Mc8dJOvg0TCinV3RHLlAD8RIZhUY3fRNRymb
	 jR6tFYBzPxzYzq0tkjMZiK/7qJpnwAApXP5pvM4uG8nFTrJt8/sY2mlo3uWmEyI4KbYds
	 vdnMeNai5cnI0rEr50eCFT5so8qLt3r0uNQsBKenVq77AVlva45B6iAxN9S5Zx7pG5G3K
	 ZnujxWm38jLuUCk5nrQ3AZJC2eMHY8TF60SdGEZlTTrsUWSWz4bCrbHx1vGGTo+FMig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966326;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eoOXQPBDFhnCMKfskc4fOcAtZ1DgkTywDIbHz/3NuhU=;
	b=qvHtF1pJ6qYNAPQZCTy8vkka7Jk0Amw+bFRq6q1D1lJ5CuMuFZ3CNiBruzTqOYIE7cyD
	 y+bTlUABrAiTCG3VXXF/GBRTSrNAM10XRKFgwJubzRjbynz7F7jsoVYNILnrnnalJvAwL
	 29s7pDPspu8JSpJjfZHR/CA9pu8ARz7LY3SZ/JcHf8xivFkEPN4ZLkibIR3IOCJRAOmpr
	 bsZeysB8yPa06boi5rsKz7yqyLtj5ElhqeZiuUkoqIxEgPG4JG7LytTqc4FHrIVA6n4wk
	 qI716hwufL/BrL+8nEYZIGNlqws/H6pPZtWs/x6awTFxxsKrsS8VgzxaB/bux1YOzuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EVZwRtW+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98453606A333
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 19:05:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EVZwRtW+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797966326;
	b=Z1aaW43DjMhOkFFoVUkwfQF5fWwc4M/kUv3EoliPoAtA8r1FrV99aLchJYSVtls0obar
	 Ew1iluORi/wZ87hjsQyG7Yz0X9ym4VwZ6XY++ff5Ak5fsOlyuR/mMNu3Hzwk7yf3u+ood
	 dnAK8L4sKYqDCI2gNS/M1/Wgi2Om5Eu7teRihPY7VSV/yb8gFWb92hHsLKHGCCM+bKu9g
	 fIU5u5qh/NiEr+BwMKoo4n4WuVIGJzRfn2tbOWdIXXCD/7TfOVdbhu4bGLLJUsIP6jXQD
	 rH/3LuyT+Fi+WdiYNEoawJtKCMphE2Agm6YMAbeKAvHJc6hmdcSi0ZFR+rYn1H3OAvQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797966326;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eoOXQPBDFhnCMKfskc4fOcAtZ1DgkTywDIbHz/3NuhU=;
	b=UtthUOqpsA3Nv4x2vejWfqy4yx7Wp8gCP5SRK5aKnizXipdekgnUeaRyDWUXhf88d/7m
	 YG5hg6/aLWXo4OMhXePOcCG0j/K84tnfiMucKqbJoWn7V7bpF2FUE8eLB8weGbp2QtjjG
	 6AKvWY3nIop5SDxyNPaPgUJ5OEDDNkQwNYDhPjdxz+ADGDzltFb3/ibJh7XAv3xvHkyI7
	 49Wg+vrHSTFHNjF21S6cS6janx6MldukJytFZuseh3SzM9v5VKsv2pB78hJj/vQ9rNMSo
	 8bKKoBabMtozzu3640e/gcTLO0o84ohfsoM9E37k+LJjV3w9GV8dlctrGQcdAJ+IKvg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C9C131F000DA;
	Tue, 22 Dec 2026 19:05:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797966326;
	bh=eoOXQPBDFhnCMKfskc4fOcAtZ1DgkTywDIbHz/3NuhU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=EVZwRtW+/W1RLvyStbj+dEvqFa77hlsw8pRFAC7Aa6IhVxOYHUSAdlved11flG5Tv
	 7onJeSKo9+52K8a8r0f4VJHXhPu+xOY2RH8Vq0bSeEEiAoCsV/1wf9CtTLLpicsMNo
	 Xqjz2e4SBelogsD7ki6qsBP3RzhAWsO/cVKuWHpOukAcKc3kldr8wqWw4ynMFsOrVz
	 at6X+yfpyRpESeB+2Qoq4l6fhpfjzStJilFSRUP3Gz5/guOGmyaMQyBm5nE+xoLC3H
	 H+825e47dDsjPY1+TWegFMGge11PkyzcR17TtRcytDKZnhCQTlp+q7isM/68i6xYA1
	 O2bF1SCsh+NXg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 56A0C56A7B;
	Tue, 22 Dec 2026 19:05:25 +0000 (UTC)
From: Jens Glathe via B4 Relay <devnull+jens.glathe.oldschoolsolutions.biz@kernel.org>
Date: Tue, 22 Dec 2026 20:05:15 +0100
Subject: [PATCH v2 1/2] usb: typec: mux: ps883x: Don't reset a retimer
 configured by firmware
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
Message-Id: <20261222-ps883x_probe_cleanup-v2-1-170db63202e2@oldschoolsolutions.biz>
References: <20261222-ps883x_probe_cleanup-v2-0-170db63202e2@oldschoolsolutions.biz>
In-Reply-To: <20261222-ps883x_probe_cleanup-v2-0-170db63202e2@oldschoolsolutions.biz>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, 
 =?utf-8?q?Ram=C3=B3n_Jes=C3=BAs_Miranda_Hern=C3=A1ndez?= <ramonjesusmiranda@gmail.com>, 
 Jens Glathe <jens.glathe@oldschoolsolutions.biz>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797966324; l=3439;
 i=jens.glathe@oldschoolsolutions.biz; s=20240919;
 h=from:subject:message-id;
 bh=zaZJbKPkGBPl0ZfWiO1uMEKuBWxX/ntq6XWoRhPUhUA=;
 b=Z6r/6WufkKvus8UWvfkQZEZEsnkM/pgdpcEEzWhPKNnuPTROKkcB3cupFBS68khrbWo+KhpYv
 8yLiTnmK8FDBz2IJd5+DPyN63R1wLgnRsBQzYbvRRCgV6/IGg1yUM7I
X-Developer-Key: i=jens.glathe@oldschoolsolutions.biz; a=ed25519;
 pk=JcRJqJc/y8LsxOlPakALD3juGfOKmFBWtO+GfELMJVg=
X-Endpoint-Received: by B4 Relay for
 jens.glathe@oldschoolsolutions.biz/20240919 with auth_id=216
X-Original-From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
Reply-To: jens.glathe@oldschoolsolutions.biz
Content-Transfer-Encoding: 7bit

From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>

ps883x_retimer_probe() checks CONN_STATUS_0_CONNECTION_PRESENT and skips
the reset sequence when the firmware has already configured the retimer,
for example for a USB device the system was booted from. However, since
commit b38fa168a848 ("usb: typec: mux: ps883x: Power the retimer off
when not in use"), ps883x_reset() is called unconditionally right after
that check, which asserts reset and disables the supplies even for a
retimer that was deliberately left alone.

If the driver is built as a module and loaded after the root filesystem
is mounted from a USB device on a Type-C port, this drops the link.

Only put the retimer in reset at the end of probe when it was not
already configured. A configured retimer stays powered with in_reset
left false, and its orientation is initialized from CONN_STATUS_0.

Some firmware leaves CONN_STATUS_0_CONNECTION_PRESENT set on ports with
nothing attached. For such a port, the Type-C controller only reports
TYPEC_ORIENTATION_NONE and no mode switch event follows, so the retimer
would stay powered until something is plugged in. Put the retimer in
reset when the orientation changes to TYPEC_ORIENTATION_NONE.

Fixes: b38fa168a848 ("usb: typec: mux: ps883x: Power the retimer off when not in use")
Reported-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
Closes: https://lore.kernel.org/all/CAP08=V11seSLaG6fNcVEXyCyFJzpcijuj9pz_r-SMskww4334A@mail.gmail.com/
Signed-off-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
---
 drivers/usb/typec/mux/ps883x.c | 23 ++++++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/typec/mux/ps883x.c b/drivers/usb/typec/mux/ps883x.c
index 988c7a6b259ef..7557905de7fa6 100644
--- a/drivers/usb/typec/mux/ps883x.c
+++ b/drivers/usb/typec/mux/ps883x.c
@@ -359,6 +359,16 @@ static int ps883x_sw_set(struct typec_switch_dev *sw,
 		if (retimer->in_reset)
 			return 0;
 
+		/*
+		 * Nothing is connected. This also powers off a retimer the
+		 * firmware left configured for an empty port, as no mode
+		 * switch event follows in that case.
+		 */
+		if (orientation == TYPEC_ORIENTATION_NONE) {
+			ps883x_reset(retimer);
+			return 0;
+		}
+
 		ret = regmap_assign_bits(retimer->regmap, REG_USB_PORT_CONN_STATUS_0,
 					 CONN_STATUS_0_ORIENTATION_REVERSED,
 					 orientation == TYPEC_ORIENTATION_REVERSE);
@@ -503,6 +513,13 @@ static int ps883x_retimer_probe(struct i2c_client *client)
 	if (regmap_test_bits(retimer->regmap, REG_USB_PORT_CONN_STATUS_0,
 			     CONN_STATUS_0_CONNECTION_PRESENT) == 1) {
 		gpiod_direction_output(retimer->reset_gpio, 0);
+
+		/* Track the orientation the firmware configured */
+		if (regmap_test_bits(retimer->regmap, REG_USB_PORT_CONN_STATUS_0,
+				     CONN_STATUS_0_ORIENTATION_REVERSED) == 1)
+			retimer->orientation = TYPEC_ORIENTATION_REVERSE;
+		else
+			retimer->orientation = TYPEC_ORIENTATION_NORMAL;
 	} else {
 		gpiod_direction_output(retimer->reset_gpio, 1);
 
@@ -517,10 +534,10 @@ static int ps883x_retimer_probe(struct i2c_client *client)
 				ret = -EIO;
 			goto err_clk_disable;
 		}
-	}
 
-	/* Keep the retimer in reset until a Type-C notification comes */
-	ps883x_reset(retimer);
+		/* Keep the retimer in reset until a Type-C notification comes */
+		ps883x_reset(retimer);
+	}
 
 	sw_desc.drvdata = retimer;
 	sw_desc.fwnode = dev_fwnode(dev);

-- 
2.53.0


