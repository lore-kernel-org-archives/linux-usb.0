Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797177976;
	b=X2OYO8ZDm+RGld7q11DshBnud5fE/ZQW9rh40tijm9wOyV4P7hWnif7fL4IQu4cf0kO2
	 uXr7pWBF8QRsK5DrLbEqDc+zXv+c43djJr9KsZrITR8Xx9ZMyDBrJ/bM77no9XwtOyn+G
	 EteZgC5lgUF5A76kNRl2rzGSm8aUKCuyKP8kzoe0K1EfUu2YIah2AcVci0k8tbt46h/EJ
	 sm3AEe+CmjA7dywvZ8dSNrvoXI4Zx1GoqAQKYrxXmqr4UXaNLa1fh1+X/mxws8ylvRH1g
	 nGECbvx5rQsLyYIRDGN7EnkNw+iXCYbJPkTPKlYcQRv8mHfzq/X5W2QRRKTof78/cPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177976;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=019Sy+DMxcxqyQl6ULemAt8UtRVnO+hB7GpX+FJhPdI=;
	b=IJlxf6EDTuchtcR5q8VWmvAVwyAM/lQAG/FRjsNIFyP41rTsytvHlOsVxMmITqBs6xAJ
	 Y0c+J/EpmVlRZXS99FNh3IfVq/N7LhpdlGNRAx8U5pHITSZgyrbFc18kX4eJah6rdkAG7
	 E+ja1m867Lot2ltbxvLvJwsoMElF/1WZsmUs4Y0BmasGiGZ/zfTI+QPo7zd+Z7uoXZJXN
	 WTOvw3cQEtbbkryjcw3yYn/veaVw9XXi7Plhh/2i4fZYENCOYjN9bIkQgzXHzaww8WSuE
	 MoVYUZgOu28o6rd1H1kocH3mabFOykGidjvzI/da5dzapEYVGhIOT7AKEMvpfi+BpwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VKLDAwrI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ED93606A31D
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 16:06:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VKLDAwrI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797177976;
	b=EGzkMp9ZK8EMI/u+dm0ebyhqZhrpALKyONTJaCSQFXAY4c1OlTyrllDuGY6/LOitvUPS
	 5m33hOij0tb0pQxVy91bG6u6+WblU/bI8VoqNpFySQQFsSUAmWVf/gx4DQmnmUJRFQ2jp
	 O511bI0AngpAUnZmxSVSqA4aCry5TFe6VE1NMd92kzQ36gnCvy0zm/UoZfKhK05DEhyya
	 93t5V8yLWmytRhoyTMgst5UU4dNvYQzxAQaFmj0B5/g4lUQNCxW+S9Jqnlv1JkZorhqxt
	 4+FuAcRIew1UMHsn9JQ/txZCidOH5SUxtmWCpvXOY4xGHL/P/+ggqoWzkrP6bQHdtrQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797177976;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=019Sy+DMxcxqyQl6ULemAt8UtRVnO+hB7GpX+FJhPdI=;
	b=Upg5KdZejkolk6x/B+A+4Dq1dCLqGdiE1gDabdKFbz9BGA4ittPctq94ksIwt2L6qCtL
	 tyYUHDJVtwqoN1rGPioI7q4nPk/camtYbZH8wASp+4aEQvJ6uDNpDXW11pN4qeZbNCcdr
	 RcrHwN6WMlWgMuDwgNR/bNSd/Jhh7//JvK96K6nla6H7ZKnkZvh4dQ3mnUbRbqUKWBkbF
	 m1VlCCfFKCLDJpB+/u9QNL8X9Z1W/4kji3hyO3juVl22MyGTQYPebnLW8FElvtFJbJhhC
	 qO8a5CWnUhzkBY1QCmQr1hS8o2L+OaZN9Hz+3eDRUR3d8MWHtoYCfifCrDnfVE7JhWw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A8B121F01562;
	Sun, 13 Dec 2026 16:06:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797177976;
	bh=019Sy+DMxcxqyQl6ULemAt8UtRVnO+hB7GpX+FJhPdI=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=VKLDAwrIShAnlMfyPeJMUPdsTgTRk3+iGCcNn+9nazkq5zmjVpSWAwgv53w1RENcW
	 8aMv8vrOySjqpcaCx+dJyA1OSBArUQmQ+TsF1MGyTwdr3B2AgGafdDOkm8mS7BVAlk
	 eSO+V4S6KnoG1ZD6HfM+0OGFkmA3X9Qb7C2l4lxTcQ9R23rI+LMP3gu7Xj8pnvIRxq
	 0VI/tnC2jP9PBacauJk5Yk7NAZ8lJQ9kYk+zNd3Zo+CIsulyapV73+gWT4lMyNduTq
	 e/PHN+Pi17rq4zDGkzHKpmcyrkD5U9EYIFFTpGTKXT8CZZasyxmqRgAS1BUtcGoKSn
	 jXTgFJAJMEyVA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0877D53562;
	Sun, 13 Dec 2026 16:06:15 +0000 (UTC)
From: Jens Glathe via B4 Relay <devnull+jens.glathe.oldschoolsolutions.biz@kernel.org>
Subject: [PATCH 0/2] usb: typec: mux: ps883x: Fix firmware-configured probe
 and cleanup
Date: Sun, 13 Dec 2026 17:05:58 +0100
Message-Id: <20261213-ps883x_probe_cleanup-v1-0-83df7f615fa8@oldschoolsolutions.biz>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MTQqAIBBA4avErBP8oZSuEiFmYw2EiVIE0d2Tl
 t/ivQcKZsICQ/NAxosKHbFCtA34zcUVGS3VILnshRSKpWKMum3Kx4zW7+jimZhTZuZca9mFADV
 NGQPd/3ac3vcD7zNS0GYAAAA=
X-Change-ID: 20261213-ps883x_probe_cleanup-a38b007725ff
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, 
 =?utf-8?q?Ram=C3=B3n_Jes=C3=BAs_Miranda_Hern=C3=A1ndez?= <ramonjesusmiranda@gmail.com>, 
 Jens Glathe <jens.glathe@oldschoolsolutions.biz>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797177974; l=2232;
 i=jens.glathe@oldschoolsolutions.biz; s=20240919;
 h=from:subject:message-id;
 bh=2o0voGAhYtyus6XICNilCA4AOJMTZv5wfGoMK+4VdMw=;
 b=ZGSZW7kr3jdccFCOse2ArSF9XYSC2raUj0/UIxVmf6xk/1u3sZXY+f33SR+DfS8W3WgQEd86q
 yAOAYDuSrotD1sdT92ULxsH+3zNb+cOQmrvhGHppzdpdK119fiOKHjh
X-Developer-Key: i=jens.glathe@oldschoolsolutions.biz; a=ed25519;
 pk=JcRJqJc/y8LsxOlPakALD3juGfOKmFBWtO+GfELMJVg=
X-Endpoint-Received: by B4 Relay for
 jens.glathe@oldschoolsolutions.biz/20240919 with auth_id=216
X-Original-From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
Reply-To: jens.glathe@oldschoolsolutions.biz

Two fixes for ps883x regressions introduced by the change that powers
the retimer off when not in use:

commit b38fa168a848 ("usb: typec: mux: ps883x: Power the retimer off when not in use")

Patch 1: ps883x_retimer_probe() skips the reset sequence when the
firmware has already configured the retimer, but that change added an
unconditional ps883x_reset() right after that check. When ps883x is
loaded as a module after booting from a USB device on a Type-C port,
this powers the retimer off and drops the link. Dmitry Baryshkov raised
this concern on Ramon Jesus Miranda's "Clear the connection status after
power-up" patch [1]. Only power the retimer off at the end of probe if
it was not already configured.

Ramon Jesus Miranda verified patch 1 on a Surface Pro 11 with ps883x
built as a module and a 10 Gbps USB 3 SSD attached from firmware:
without the patch the SSD disconnects when ps883x probes; with it the
retimer stays powered and the SSD stays connected in either orientation.

Patch 2: since that change, the probe error path and remove() still
disable the supplies unconditionally, so they disable them a second time
if the retimer is already powered off, which triggers "unbalanced
disables" warnings from the regulator core.

It has been tested by unbinding the driver on an unused type-c port
on the Lenovo T14s Gen6.

Both patches are independent of the pending "add VDDIO stabilizing delay
on power-up" fix [2] and apply cleanly on top of it.

[1]: https://lore.kernel.org/all/apgwxjb3l3wx6uxuk5srr3bvhtw4or5x6jjdxqz4neelf5yv27@p2gpmlbvat3q/
[2]: https://lore.kernel.org/all/20261212-ps883x_vddio_delay-v1-1-95b2f8c7814f@oldschoolsolutions.biz/

Signed-off-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
---
Jens Glathe (2):
      usb: typec: mux: ps883x: Don't reset a retimer configured by firmware
      usb: typec: mux: ps883x: Fix unbalanced regulator disable on cleanup

 drivers/usb/typec/mux/ps883x.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-ps883x_probe_cleanup-a38b007725ff

Best regards,
-- 
Jens Glathe <jens.glathe@oldschoolsolutions.biz>


