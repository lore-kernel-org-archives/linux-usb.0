Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797966326;
	b=FgmECDHnlSorrxptxp0KtssVEwe9Li1N3eNUEtWBeh5purRM6hm5YHjgz0rkoATCiN3g
	 ktKVpwi+v2smfjJWCnxsPlJol8iBs9R0rxZlIxomrhdSDDngHWESSPQNUOXQkw6T9qDei
	 GgOS2akJPg9euSN0auUza8uwUGhxUHL0KNAJ9ZTURJWtHqNchLV7kuQkH4Ixxh4GuTyHl
	 J2XGhaC0ClrmnApOWvYVAOlnAyuhK0diFqgsVJH0fm/JNI7Umb9/GG1CTs9Mz1HhJi+It
	 w87+ZziPUs0xE2DLmUE3ZE0sHEDg3i44/QZDEqlOpZnVN2BRI9NNjeXiAIErqWhAdOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966326;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=qYb7+w2QFHGgTdhMN4v5AdkOe0ReB4ArSuXKV9d9XBg=;
	b=a/V7ZCSDtT3JniU7wFFUL3t2mCQGPhDW0Eq49ypSiPY9D+YA2N0WHiMvXjoANTj/zZAD
	 5as/NBR6k/mJP3nf2Y2gVHAHEaUUhlstx0LQs2d5t2mRmhJA9WM9XZK8dxnwV+kCG0iP3
	 Sz2wMWO+5tWWJCZflHlappS19ga4A2qB0JTO6Z934Lwoofm6wnwJmzYkI0lRhhQTi7Bly
	 /vGFIdSq6t+I1oyxRs7L/0I9u5vWUOeydEEqbtDUNoVcqTAi+oWTr13wwuGL+2yC5K0Lw
	 zZNGZZvhhUAPmvAd2pKLN9016fJXko0qxEpBFPh5eEGhKLEv87I/ptu/qYrcF51jCIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j6vyqYPj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98393606A31A
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 19:05:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j6vyqYPj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797966326;
	b=v0D/I3AgoHFyJNQLa81cZlJhQNkYSapWUK+iEgtVGMbrT/FvrZf5kVwywGjJfzvnFIiw
	 Ams5JaJKtu4jEEIcZxSRM1SaABg74R7g8PnB4YWwd7WVZT7WY5WXF/43FdbwUOSJr/JxC
	 iX29A0OUNrxyw3hJQgnFLRPSNyL9WEaHPcOIi6Xa/w8XoGGD9UaBlFcVLBHS/kz6tzzqE
	 1p/yt9HuJrOCXNmIJa8aRVRbYlJpjCa7A+y5BOD0OYDTU8cNx12vt5ENmoWCtVPwblyRJ
	 jU8K4r8OwwedzZCzCzBXcGguSx/LzZ8chRVQzohDq/Wcd1yGrx33sSsSNpKXXbmWA/A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797966326;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=qYb7+w2QFHGgTdhMN4v5AdkOe0ReB4ArSuXKV9d9XBg=;
	b=P3NHfFrCT74PYrEQIdNqdhEk1JWUAtC09X0XejoU/KFeUeXf7qi4oV8NauFTo05k38R1
	 q9/znd3chsNe5CbWVZ3K0WQhSoZ+xPT73dV3nKUEqC9TKPQnn6qivQlVZI10HUCZkWYyh
	 X3uWTpz+29mxylCS1F8u8gx5wCMD4dlJwBtwZz27oGoZGHt4KbPTSpZMHeCMNIb7IRWEX
	 xe9E8tqqvclcGozBySP9N1hHirgioXncsYm0ydY9yskBFtEfSDqa3vyYI79U24MLKK174
	 eJLYh8qDrl9cQxTzznxlyG1vYnvcKLBhDEXjld+YcqjLLQjHRhDF0A33NiYBftp9/rg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A9AFF1F000D9;
	Tue, 22 Dec 2026 19:05:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797966326;
	bh=qYb7+w2QFHGgTdhMN4v5AdkOe0ReB4ArSuXKV9d9XBg=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=j6vyqYPjk+0QtvrGlf/O1/3Aemwh7MWVALZoTgBaRXcEeCgBQFRpP9sdDX9TZug/f
	 u2XJACdBVa9fQ4irfFl2rkPOmYbFC+8oDrs4jl20UkimWpX+ltaNQYLWS0f75e9kfJ
	 FPifK999deVFZERVLcML9FKSWJCx9DTPvXF+yk+awPwkZyzN1UnXJmZqKqLA3aFxLu
	 UWSLmtn9zR/ZuP2mJgc2qn9UOJ32InWkQn6A99CNBudnXmsWsWXV3oFmmwSalAonoZ
	 KHOGskLasTnIuLUqPUf1E4akCPRskwOa6tv/ac9jMmB3VRgF7rvFOvkfXN/HvUm0BO
	 BlGjy5uKs37PA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 08A2C56A7C;
	Tue, 22 Dec 2026 19:05:25 +0000 (UTC)
From: Jens Glathe via B4 Relay <devnull+jens.glathe.oldschoolsolutions.biz@kernel.org>
Subject: [PATCH v2 0/2] usb: typec: mux: ps883x: Fix firmware-configured
 probe and cleanup
Date: Tue, 22 Dec 2026 20:05:14 +0100
Message-Id: <20261222-ps883x_probe_cleanup-v2-0-170db63202e2@oldschoolsolutions.biz>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WOWwqDMBREtyL5bkoeqKFf3YeIRL2pgeANuSq24
 t6buoF+noE5MwcjSB6IPYqDJdg8eZwzqFvBhsnOL+B+zMyUUJVUUvNIxui9iwl76IYAdl4jt9r
 0QtS1Kp1juRoTOL9f2qbNPHlaML2vlU3+0j/CTXLBjR5d7SpZOmueGEYaJsRAGNYlv6R77z+sP
 c/zC7p+mIbFAAAA
X-Change-ID: 20261213-ps883x_probe_cleanup-a38b007725ff
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, 
 =?utf-8?q?Ram=C3=B3n_Jes=C3=BAs_Miranda_Hern=C3=A1ndez?= <ramonjesusmiranda@gmail.com>, 
 Jens Glathe <jens.glathe@oldschoolsolutions.biz>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797966324; l=2464;
 i=jens.glathe@oldschoolsolutions.biz; s=20240919;
 h=from:subject:message-id;
 bh=uagM4khQptrE+K8FKdeONgCZd6h25Kz9Vl1/FYmpazY=;
 b=WVvD9KBXg4Qt5YQcQ6gWj6yEEJFUffXBErsfeI8okxEQaygOV96aAf1v2sO286+mFLShFdC6n
 Fpi4pbRCotxBrFhta8lP7muhjxzryNW9rt/QGRU03O5k0MKBgLpOjlT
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
this powers the retimer off and drops the link. Only power the retimer
off at the end of probe if it was not already configured.

Ramon Jesus Miranda found that v1 regresses idle power on the Surface
Pro 11: its UEFI leaves CONN_STATUS_0_CONNECTION_PRESENT set on both
retimers with nothing plugged in. The Type-C controller then only
reports TYPEC_ORIENTATION_NONE for these ports and no mode switch
follows, so the retimers stayed powered until the first plug/unplug.
v2 initializes the cached orientation from CONN_STATUS_0 for a
firmware-configured retimer and puts the retimer in reset when the
orientation changes to TYPEC_ORIENTATION_NONE.

Patch 2: since that change, the probe error path and remove() still
disable the supplies unconditionally, so they disable them a second time
if the retimer is already powered off, which triggers "unbalanced
disables" warnings from the regulator core.

Signed-off-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
---
Changes in v2:
- Rebased on next-20261221
- Patch 1: initialize the orientation from CONN_STATUS_0 when probe
  skips the reset, and power the retimer off on TYPEC_ORIENTATION_NONE,
  so firmware-configured empty ports no longer stay powered (Ramon)
- Patch 1: dropped Tested-by (Ramon), Reviewed-by (Konrad) and Acked-by
  (Heikki), as the logic changed
- Patch 2: unchanged, picked up trailers
- Link to v1: https://lore.kernel.org/r/20261213-ps883x_probe_cleanup-v1-0-83df7f615fa8@oldschoolsolutions.biz

---
Jens Glathe (2):
      usb: typec: mux: ps883x: Don't reset a retimer configured by firmware
      usb: typec: mux: ps883x: Fix unbalanced regulator disable on cleanup

 drivers/usb/typec/mux/ps883x.c | 30 ++++++++++++++++++++++++------
 1 file changed, 24 insertions(+), 6 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261213-ps883x_probe_cleanup-a38b007725ff

Best regards,
-- 
Jens Glathe <jens.glathe@oldschoolsolutions.biz>


