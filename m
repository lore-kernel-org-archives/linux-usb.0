Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043693;
	b=FCaoUukejTNG76dJBdEAUHExcvOzYCoVfAhZSW97aqkcEDYU19OdCsBTz/KGGs73/odA
	 TbCAskQmNxY2mAHN8/7bPISxsAR9hdALtk2VWOn44am8o4X5zpdsSovwYz7wOubUdOtSF
	 z4VjJAtLue7nhRpx2Nvyz03sqwSeGd4dWBovSK40jExYVdpHMMXri0JJGQNPHPbw6C+6S
	 Z7Zyn4Y29nG3J5pVnDRHVuBHSoH8B80N4Ez5BYvaLzOkHsVXsOb0SiFb/nwJfuoBo4cf2
	 xjj9yP/8//zGHLgpyr5WSIyHNpa2roViJnTWdpw50BfQ2Z/qfqgzwS63zMjHaAMbBNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043693;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=C8RbR0YVOPAZxyAMe/jTLBKEOwTKNimMt+7AEknZJ2Y=;
	b=RoMExH9Cq406L0mSdq5waLq+DpFqrOfyD0/26tyACu0SetjF+diWlXC0K47HVV8eS9Sp
	 cUpMbKhFOs4EbBFEycNMz8Hv6lMMOqlovERVUsce6iIC8vIjX87jAipwjO7U4q1TuUa6C
	 rxPYzEFyBVAVp7IyjiL/q6RN4EhvE3wRBrhP61Dm1WSb5kp7U48+7BBHMkFhuCUyD2xd5
	 evnF4eXhUwIdJtBOkzCy9NRp7c2fK1+cR9mwmsuOrZiG3XXu9IWowY8eZVcWxqTYX2DyY
	 OumijVYKj6cl36HBUY7LvO46eaQ0aW/LoXRveYXbfNNUw2qDYDgbThONH9mJreKfGWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OjccGOsI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60746606A325
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 13:01:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OjccGOsI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A0561F0089A;
	Mon, 30 Nov 2026 13:01:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796043692;
	bh=C8RbR0YVOPAZxyAMe/jTLBKEOwTKNimMt+7AEknZJ2Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OjccGOsIwHEPMxYQC4rJomleLG92IOWDtgtrrY49AdO2G0KgeOzCFZ3ZNBq0Dr1it
	 fqBbwWEv/gGxWdM0oGEhS8T8NjuMNHT03BNtLNqzD5qV3J4hXORyF1oPHHD9vOVEg5
	 SCogHraU0usleUcTnRX4mLYARvXwYOrtiK7kQa8UzZjcmIbAzFPnaopOAUauC9smPr
	 QdxCU05VzFVjI1NGQCSQPE9JgLWxyiP24i3PtTUQw/CUqgfplp2fZABYHZIv/nRPTZ
	 1Ekr3z2RWL7FyfrGSTfgDOppvidKzPJykXtw8yUoKrPfy1DPKTFX6NGvy2dR+QBQRT
	 QLFnW0Vl9oXaQ==
Message-ID: <sashiko-outbox-241127@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: typec: hd3ss3220: select REGMAP_I2C
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pengpeng Hou" <hppiscas@163.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261130125841.77570-1-hppiscas@163.com>
References: <20261130125841.77570-1-hppiscas@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 13:01:32 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

> hd3ss3220.c initializes an I2C regmap using devm_regmap_init_i2c(),
> but TYPEC_HD3SS3220 does not select REGMAP_I2C. The driver can
> therefore be enabled without the required register-transport
> implementation and fail to build.
>=20
> Select REGMAP_I2C so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
>=20
> The issue was found by our static-analysis tool and manually reviewed.
>=20
> Fixes: 1c48c759ef4b ("usb: typec: driver for TI HD3SS3220 USB Type-C DRP =
port controller")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130125841.7757=
0-1-hppiscas@163.com?part=3D1
