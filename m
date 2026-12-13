Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797177976;
	b=YEcFYJO0+L22tp1l7w4cQ6ZZt02H0J5sZi2EQNt1sg78m52P/AYks475H8XNiP82duLp
	 +fIPHvkDAHTy2lG0qnayiwaTiFlezDXCmZjE7D+N+a4CMKsYrvzmVDvfDFyoq9Tglqi+i
	 iAldaP7SuCHx9dLT5Vw/kRZn82QmpoyUGEJhH9olSy5JTU4KVsDPmPUYGan1EfZd96JIJ
	 ly8NLTyPstvQyh8pInEXq4cjoO/CQ0MGr16AhhxXXvSQZYwmlov87PmH9XzKGQX2lc7Pv
	 yBQOcbu39zuwPiI3A+E6QTvsmgvC0AO+TE1kSVz0XfkaLw0kC489XAvZWltDYEwzMUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177976;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=P6DrULh91LM1ykIZ94pxQ+PZz2L4D+8K8qKnU4TFvP4=;
	b=Dt7fh7iPN7KweJlODo5KKmVYdVkWN1lf6GClXIGY2mUFBelipM3rwrwtr1jIZKvLX3L1
	 7JrYqbVXavvW6I/ufVf0xfEhBpuy1NHyx8i88imNXAwhVZJEN1EK/s7i+RcaHQSUENedF
	 6pGMHxhp2kSV0eIDQlmaj5p714IIf1EgQbOdQW32noYBdD7i33SMSspBYTRoo7lu5fOZK
	 DbenLBS619tgHGt1RgIdp0WqsJMHztIcuwg0cNSYjrqp9L4xMDtIH/dJ1m1dFwdxO2Ohh
	 e5z1zZHO86LgVQezVNIuaPcOLk1ELIdrZHFq5K/1U1UtNTGQkLaYcYbjc87R9ptKOBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MSUpJkz6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB2DC606A329
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 16:06:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MSUpJkz6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797177976;
	b=qIhoxhlRqiLtZlQcHkuFMx7W90PS3aCtaXIeN/zLmWs6iM3xrNu5pSoyZ6pcjdPonbKN
	 u9fsDPLJMIqu42np0Xx268NqixFTGKhRd1IRmPKOYh6EULX5pwf3jlLFCRYufWvZvlZBa
	 gCfd1hNQk2JP1gE+MnJTzX5CLqg9lqM1IbXQPwfHmtIXtmD197+dFFJU1co76D1u5RwJz
	 4YX5zamhaGnIn/wpN2OBhGeWDW1YOtbBheVYMfBodsyX1ij5n4AjWLb74WtM5By96JLzy
	 8jj72weNee1wXzqmqu9hgBTr1zVuFrDoNEphfWSjDorWMdcb/B3j9QWnKihqBUCDnuw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797177976;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=P6DrULh91LM1ykIZ94pxQ+PZz2L4D+8K8qKnU4TFvP4=;
	b=aOkPq7dctbFnd8Lamy+V3V7u84dL+hruOuZ9i6Kv/0WXGQc67pHFzptETEuBhrM+MMO/
	 Vn2quXR1nuZIM2ZR1pduoQTjGejWwrTA7Msum7iWJSaRzBRfTjq2JnpuMaF7EXvIohqYL
	 ePyDvpLs6EDCPgWQ11QO1AJMiz5dAMCnY5hMLy6X1GgpQoB6cfFpKR0CrjXAxezrSSUWK
	 PsPDj4vWpQ7kl84BsX/7AdQ6LKSiHGokceTBaNOPGelqxl7grsgJ1SCmWlkjfedlPoJ4P
	 q98MSFxHmo9xdbX+Gw1VViHoiK1vBG/7YO1w3f+gZ7MZY2Faf5epsCg9bLKWai7cMwQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 38E841F01563;
	Sun, 13 Dec 2026 16:06:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797177976;
	bh=P6DrULh91LM1ykIZ94pxQ+PZz2L4D+8K8qKnU4TFvP4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MSUpJkz6gjOeeaCx7D7411HiBSmevBpGNM66U8boeau7O5bbC+i6QqT97OrsautcA
	 XUTr3niyMyWu7QnzFIfC1zCIL/cLdSLl1mdtVGo/oDoAUfNlyuYjEEcyoYXAzU4ZKX
	 tPmiJAZrWjIxPXQmMaNiY+9B4SuaKgDVm9NyXFkru6+thoz1SVVd5qhRq6RuLmsl+d
	 NOENxVKZ20AEgH7U0/WJKzT2ROpi6klK4dwSLKurMLeOmEvxTcC7dpB+uyo/a1il/f
	 cCCrVAXfq1vxqeluSEB9n92q4y3HRUBfkIs0LPYPFRKJ2o+onj1+1et9ufKLNGv+xF
	 rj9b0Dse5mfRg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B63B253556;
	Sun, 13 Dec 2026 16:06:15 +0000 (UTC)
From: Jens Glathe via B4 Relay <devnull+jens.glathe.oldschoolsolutions.biz@kernel.org>
Date: Sun, 13 Dec 2026 17:05:59 +0100
Subject: [PATCH 1/2] usb: typec: mux: ps883x: Don't reset a retimer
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
Message-Id: <20261213-ps883x_probe_cleanup-v1-1-83df7f615fa8@oldschoolsolutions.biz>
References: <20261213-ps883x_probe_cleanup-v1-0-83df7f615fa8@oldschoolsolutions.biz>
In-Reply-To: <20261213-ps883x_probe_cleanup-v1-0-83df7f615fa8@oldschoolsolutions.biz>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, 
 =?utf-8?q?Ram=C3=B3n_Jes=C3=BAs_Miranda_Hern=C3=A1ndez?= <ramonjesusmiranda@gmail.com>, 
 Jens Glathe <jens.glathe@oldschoolsolutions.biz>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797177974; l=1961;
 i=jens.glathe@oldschoolsolutions.biz; s=20240919;
 h=from:subject:message-id;
 bh=A9NgiILf5/C1T2vj68kMfaiscfjeMDIAbKr/eYUdZ+M=;
 b=tkG0e+bqPAViW14d93njHZpux2LQH1I+JgK+sVGb1iG57w+0KL/cSATnNwcnCV+5KP1knKQOl
 xm0e7A3tVS2BnD2QHaVbD4VqWS4aQz0xguw5Z0NniQ11w9ZqJ28qY2t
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
left false (it is zero-initialized). The Type-C controller replays the
current port state once it can acquire the retimer, so the first
notification then either updates the configuration in place or, for a
disconnected port, powers the retimer off as before.

Fixes: b38fa168a848 ("usb: typec: mux: ps883x: Power the retimer off when not in use")
Tested-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
Signed-off-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
---
 drivers/usb/typec/mux/ps883x.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/typec/mux/ps883x.c b/drivers/usb/typec/mux/ps883x.c
index 66072a08d3bde..5c5ab3b26b80c 100644
--- a/drivers/usb/typec/mux/ps883x.c
+++ b/drivers/usb/typec/mux/ps883x.c
@@ -497,10 +497,10 @@ static int ps883x_retimer_probe(struct i2c_client *client)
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


