Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798591707;
	b=XMmy9b94Y8LWotNEN54jgcP+qxLZw3/d8U0U12kNz3JyLpLQ4DT2ku9ggDSf4f4ABaI6
	 lHZ5KXnSRLiP5Xch0hRCfzCANNXnW5UeNEQwoGSgVa9Muw4kwx5QI8n4AwuGXMuxsiyf/
	 q4FpT9FT3QPahDGxd1BI4SHab1+LoQyjJtGLBTTVZX7cFVECOJnoO7wUXjM83/Iw4aTga
	 op712v/WH31JIviI03YUmWxQxd1ugjpN6eURxuILx1Gy09krEiVaB0QLa4AeaKC8jQwHk
	 NUqfJ4T9okDO0eqCZNyM8u2dnrM/p44dOBlUFMbBWQ4IkPWH7o5RBzX+7joX/4aWiDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798591707;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tXEL0qjDLLhe+L62tjlQjruwjK7mdBAnqrYMS8MPkgY=;
	b=hSSmORDyEpyCH103mopt/13GgvzwVPc7weKbqAwZZR1xhzx4d8zUy6I3NeN+DCiK6Ddd
	 HNqIdSwLaRXfw/0445+JWU2Rj5hNIHVxlB0Caog7pjFSbliclzKnDWvrx1WpenHhWAmGu
	 dPIvbGcEXw3S+lDChWvNEj4fpfRvNDBrmC7KOfP4Dy+0eAGbjcGz9uy7oSZyVw6513sXP
	 v+66QTgB26Ejc9Pc9KEWLJslQbP6nTWhupuKPDuLA/O8a9bD5nGPDfxIERNoUCYX9ANTB
	 lLS+sqEHnWyq1yuRclhLchD9qKcbCO+nLctfg6aLayRlBbCdqdLdo2jlAsJv2XqXhJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GPbnjiNp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C08F606A68A
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 00:48:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GPbnjiNp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9D551F000D9;
	Wed, 30 Dec 2026 00:48:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798591706;
	bh=tXEL0qjDLLhe+L62tjlQjruwjK7mdBAnqrYMS8MPkgY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GPbnjiNpIK4Z84J+TF66Kn90LXV2XWto+XXJxGAs1QKAlLOIZ1plUGMtC/FLLCnhg
	 RMTk3TbbXja3Ri2ytyBuBrDKN2gMIW3sLbTQx+7xd9n9wxp0w00X1w/dOus2kJG2hG
	 QDYyKRDcvZKVQiufZdP6ikadTZ49j9cEP0A9bHsw0X+lirQ5BazZ6I365Ep43U1tNu
	 h1yId7fqy29uiLZ74NODGFdiuRHVjbaCAH6gZ3XY05bgvdPIBu1QxHyRnY7M8xHZKH
	 Q31caP06R/FRsAU9T316pYyNFlsmzvo0yQg2nQSh6zE7PHFCkjlJrK5gq1ejhnUIfY
	 7mniu4SKJ+gOA==
Message-ID: <sashiko-outbox-292206@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2] net: usb: qmi_wwan: add ASKEY WWHC050 with
 Qualcomm ID
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marek Figielski" <marek@vanilla.pl>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261230004348.3267550-1-marek@vanilla.pl>
References: <20261230004348.3267550-1-marek@vanilla.pl>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 00:48:26 +0000

> Add the ASKEY WWHC050 (Qualcomm MDM9635) LTE module as built into the
> ASUS 4G-AC53U router. This variant enumerates with the generic Qualcomm
> 0x9026 product ID instead of the ASKEY 1690:7588 ID that is already
> supported, using this composition:
>=20
> DIAG + ADB + MODEM + MODEM + RMNET
>=20
> The existing QMI_FIXED_INTF(0x05c6, 0x9026, 3) entry belongs to another
> composition using this product ID. It does not match this module, where
> interface 3 is a CDC data interface.
>=20
> T:  Bus=3D01 Lev=3D01 Prnt=3D01 Port=3D00 Cnt=3D01 Dev#=3D  2 Spd=3D480  =
MxCh=3D 0
> D:  Ver=3D 2.10 Cls=3D00(>ifc ) Sub=3D00 Prot=3D00 MxPS=3D64 #Cfgs=3D  1
> P:  Vendor=3D05c6 ProdID=3D9026 Rev=3Dff.ff
> S:  Manufacturer=3DAndroid
> [ ... ]
> E:  Ad=3D88(I) Atr=3D03(Int.) MxPS=3D   8 Ivl=3D32ms
> E:  Ad=3D87(I) Atr=3D02(Bulk) MxPS=3D 512 Ivl=3D0ms
> E:  Ad=3D05(O) Atr=3D02(Bulk) MxPS=3D 512 Ivl=3D0ms
>=20
> Signed-off-by: Marek Figielski <marek@vanilla.pl>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230004348.3267=
550-1-marek@vanilla.pl?part=3D1
