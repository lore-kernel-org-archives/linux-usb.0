Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797773441;
	b=JN6P+EacMyr4sfpq9zbXY81Fxk6bwj78QNlThYPqvlnb01dOtEygIlIMMmjlGKt6bHdY
	 8dzbGZxIcmPrzegILurRT8rh6b1oGiF5M5joS+bh3uRgRWf/c4JKZ5eb/nVV1sKc1QB5o
	 rDGj7EUJ99RTKxVeWs1LsaKrf4ZJkIJjoHeIr6Azp92Wo1ly7/CxwZWjioIhVvIk4DXne
	 wgQ93jVtQ109OaFjLhml1HiAZqheERZrbXMUPrOjlmmDYa6o3ZSpyt7mQ8tTaE06JWENp
	 40Ksf2TBfJIX0VJDYtETvk2fseurRXEzIfwHOlD0H80rISWHkcRY/UWSff73/lgz5mQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773441;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1ztLZCx+vXV8BKJczGoy+EjHdzgKZsiVJldYpbw/GuE=;
	b=SN6CrTukTSnYYVQPRbvarByfQ9o6kbnNNH5giLQhY0upgMeJ5BAP1IB2zK1dBVPZ3QBa
	 J0gx/SK49NHk/UpgrRAk7bxmwVQWkTPvAdXOiDKc6v2BuaNBjn2pKNtDS102BoLzlihXV
	 Ny6R8LFQKLwCY3wZvKlUTWMILLnP4xOSKcoXCNWwQ0jTy+jhVcUcMoWfgppbkNKKlICad
	 whlkaU0bKaxsZxuBNmv3AlYiUTOINAzzoS2oUcS8M/HjIC9yY0iZBgAoSzKv+5XDo7OZl
	 1/FfLXQwL36Ne/4sUsSWUqs1gG1oT9tP1Mf0ARgB7BuBWUgARF/nLSNaXu0CTv9FJXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e7i7eAp8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45F90606A31A;
	Sun, 20 Dec 2026 13:30:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e7i7eAp8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797773440;
	b=SmBiqpA2UU85iWKMEnCW3rJeSe0AEgubIh+iCvLnpkeXFlpUZBtqNv3Dpue2QWcFAZBp
	 tO9Tx/OPncW7uF7UEKLCU1PLeurWD5CuXraZUazvrvZxXeG/HUYVwdMUyZGNuOBK3BF1g
	 mBObbuXuF16khvkfqMa5AQwpNDoKsihnZnPNui09f+FUm8B9YxCgs0BPpMfyTOmpqjor+
	 nPHG6MZmnJoDpmmmVFFlC8PFf4R5Y2QxfrkZ5uNoU8ESiOa3BM2Ec+zV9C1LJ48jmW4gy
	 qtGIBe7qSVj4kdfjMFA39afuNX9+hXztVcDTNEqbf7AX8aZhoo9HTLco/LHaeppfC1g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797773440;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1ztLZCx+vXV8BKJczGoy+EjHdzgKZsiVJldYpbw/GuE=;
	b=fSt9lA0WC7rLLRaRVBJFmaZyYWZCReNDJLyu8eJtoMobtg5k4J/HQHQS8n9Y1XTOBBFB
	 iLOjBwiUhSo8HwJjRS0aWGM88G0n7I2zO1+36ZFtXwkQFeiHbwX3v/Llrr3BaUVdNDAlE
	 zPO0Cu+CB8Oa7zsjjKN9ftGIAyQ+NKYljMGrK3YzzQs5LQhSyc+Lh0Hfg7cEyzluNakre
	 HkHkmYMaOkW0h3mXdG0QA+yBLeHlcQEYtadQza31QYsSEb8dugmt78ckgBgLXC1uxk6u0
	 g1bZzuxA6Sdzbr7X5tlemE6iZc6axWQU2t8a6365843a9kz+FBuQUu4D6JRN00ov2EA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3F6B21F000D9;
	Sun, 20 Dec 2026 13:30:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797773440;
	bh=1ztLZCx+vXV8BKJczGoy+EjHdzgKZsiVJldYpbw/GuE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=e7i7eAp8z+ZlP5D9jjofFINqImTeBm4+2I4c1bTuxoICbo/eIJLOChzKal3s1xKEy
	 0X+MqLqIR0jWEr600qwOUf+tFeKNsvxyyHPNW00o5hkQPIHkFZxKnWrrJwPdcodBCI
	 tNCKHIMOIvKl1J/jSVuEQftiGuESkcr8944PABslvlMWSEtjX6lxfj4+W6tgzpXhgX
	 FFGGezqpA1o704h4W56M2xRMb5cJkwIrpkZBemwemAS4hgkn1ZahtH0CbFpNGx3HoZ
	 w7j4bWNxnA4HUSPjsaFia1hFj518i+WHaB0U2iU8uBipkgwow7PW/ieO3d/ceZJM8Y
	 onPTWeSrGQ50Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8F8B755CB5;
	Sun, 20 Dec 2026 13:30:39 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 13:30:37 +0000
Subject: [PATCH] dt-bindings: usb: amlogic,meson-g12a-usb-ctrl: Add SC2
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
Message-Id: <20261220-sc2-usb-v1-1-e87b05065763@gmail.com>
X-B4-Tracking: v=1; b=H4sIAHzYJ2sC/yWMQQ6CMBBFr0Jm7SRtg9h4FeOi0w4wLqrpgCEh3
 N1Wlu/n/beDchFWuHc7FP6KyjtXsJcO4hzyxCipMjjjBuucQY0OVyX0qWdPw9X45KHan8KjbP/
 S43myrvTiuLR7MygoI5WQ49ymFqIeM28LnnV7g+P4AYY9QC2SAAAA
X-Change-ID: 20261220-sc2-usb-8d4e8b6508d8
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 linux-usb@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797773438; l=1829;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=rL2AlTMtHPA1i9Nkwt+FJpYzW7IKr24bNcSvoqFxYzU=;
 b=s43XbMbYUywKB3/SMwCYZaKK66bUxFdMDE2fZe7dtIhbQQNPlQYPBne4jLc7zHO1v38FtmkVI
 VUS8Ok7oh/mBwSSLJsHJjRbJmPm+L8xIlNI/Bfi0b29/Ij7GXe9gURt
X-Developer-Key: i=msingh2127@gmail.com; a=ed25519;
 pk=ovdfAebwOSneWpC4XMCc7d3WfD6+yQ/WxX4HXjHzoWc=
X-Endpoint-Received: by B4 Relay for msingh2127@gmail.com/20261216 with
 auth_id=1898
X-Original-From: Mayank Raut <msingh2127@gmail.com>
Reply-To: msingh2127@gmail.com
Content-Transfer-Encoding: 7bit

From: Mayank Raut <msingh2127@gmail.com>

The USB glue of the Amlogic SC2 (S905X4) SoC has the G12A register
layout (two USB2 ports, port 1 OTG capable, dwc2 for device mode and
dwc3 for host mode) and works with the G12A driver data. Add it with
the G12A compatible as fallback, like S4.

Signed-off-by: Mayank Raut <msingh2127@gmail.com>
---
The Amlogic SC2 (S905X4) is a sibling of the S4 (S905Y4/S805X2) with the
same peripheral register map for most blocks. Mainline has no SC2
support yet; this is part of a set of small series adding it, ending
with the SC2 SoC and Jio JMSC200A board device trees.

Testing: Built on next-20261217 with the combined SC2 series.
The revised device tree has not yet been booted on the board.

Tool use: Claude (Anthropic) and GPT (OpenAI) assisted with porting,
builds, hardware tests and drafting these notes.
---
 .../devicetree/bindings/usb/amlogic,meson-g12a-usb-ctrl.yaml          | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/usb/amlogic,meson-g12a-usb-ctrl.yaml b/Documentation/devicetree/bindings/usb/amlogic,meson-g12a-usb-ctrl.yaml
index 336ed64170c6..4ed59e02f80e 100644
--- a/Documentation/devicetree/bindings/usb/amlogic,meson-g12a-usb-ctrl.yaml
+++ b/Documentation/devicetree/bindings/usb/amlogic,meson-g12a-usb-ctrl.yaml
@@ -40,7 +40,9 @@ properties:
           - amlogic,meson-g12a-usb-ctrl
           - amlogic,meson-a1-usb-ctrl
       - items:
-          - const: amlogic,meson-s4-usb-ctrl
+          - enum:
+              - amlogic,meson-s4-usb-ctrl
+              - amlogic,sc2-usb-ctrl
           - const: amlogic,meson-g12a-usb-ctrl
 
   ranges: true

---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261220-sc2-usb-8d4e8b6508d8

Best regards,
--  
Mayank Raut <msingh2127@gmail.com>


