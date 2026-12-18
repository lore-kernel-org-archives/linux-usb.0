Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797637842;
	b=4YzdT0bhu0Bz8trRjCOVJbEJuivoaAU5ypOu4KyGrXp6L4ooWszkbxvohVyjmaN4p7en
	 HayZ9LWDDvS1XkyWJ48bxnvPVo23fSQAkYPBTfCA4Olm1X5sCk1Gf4eTXaq/sBaQa34H/
	 uR9U3zwddWgiJW8Q5WN1U6y6kpPUZEzx/+usA4zdHcsdBXy/K5urz08Hd3IzvQyOjUlt7
	 JT0eBBlUl41iloEmjJO9hHP/+KvD2QQLuU6C9DGeZ2AzYGNdwVHMQaKfU9/VsyIp2Z6T2
	 BP7kk7WtwE2YJCaA21ibaIMfAblHdsEfv7HtJJS4GEV3xLiKbEk/R77jHqANjCrSbdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797637842;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mS8Chbc37cgINl0fedZVSF0ylKRpT5B6Ch5ACbL6TUk=;
	b=u2yDK4tgL7Ug/KbPNXzMwDAtsSZukYy20kHkgi8PLElUp2Wt6QlqqPIsRt5Cl83l2T+n
	 yDPa4uewM7QZKqywqrzfGp/MluNxiisUBwraAG9eEkpP8MgJ9XWuiDqBLgw/qyYHhPZju
	 A0ox+mQqAsbMf4qxLlbsThJSV5GtpwE2H8hmwCJi7ZTF+h6FdF6AvnctSpHwU6w6m67eg
	 1lU3LW+c/m76JUPEDWXRK7B4+rt7NNBYHKs2fc3EsW1G/WlWzw8p5Uf+yOl6A19MSINBL
	 C4FbpEgbHUzINsqel+rh3SJj8+U0tFmYDfXolB7gvHA57bIoClMBG5tEy7BYyCexB6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d4kA9Kq0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46F45606A32D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 23:50:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d4kA9Kq0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA1601F000D9;
	Fri, 18 Dec 2026 23:50:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797637841;
	bh=mS8Chbc37cgINl0fedZVSF0ylKRpT5B6Ch5ACbL6TUk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d4kA9Kq0UmVseWZ0aykg+64m5sJ2ISZ/m7dn3d0C2PuGv3s1UVk509SDIbdisr6UZ
	 CjunVHjwUqZoF9Sf6SYjxqA1pueEtfMYvLkql6dFF7DrK5Qcz5LvtYj8rLBKP8cZ6a
	 CPX3KgIRg8+8aE8A4hR9+r4K61ZFEiWJ/iovM60iNCJlgAQ5vJlQEm7on5Y9I4ObS6
	 ViQucIHC60NDbenIOr8C5wk6NIEDtF3PSbe36RzY/GcOkIwjYfXgTVbOTZXG5l1VC2
	 NzmMnJaZLijeWREWxcRlDb5uhEF5uy4EKMQcMS0+04ITT+S2sMO5ICp11M9aMY6D1E
	 OMh2aW67jP7Lw==
Message-ID: <sashiko-outbox-278841@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net: usb: qmi_wwan: add ASKEY WWHC050 with Qualcomm
 ID
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marek Figielski" <marek@vanilla.pl>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261218234326.2473304-1-marek@vanilla.pl>
References: <20261218234326.2473304-1-marek@vanilla.pl>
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
Date: Fri, 18 Dec 2026 23:50:39 +0000

> Add the ASKEY WWHC050 (Qualcomm MDM9635) LTE module as built into the
> ASUS 4G-AC53U router. This variant enumerates with the generic Qualcomm
> 0x9026 product ID instead of the ASKEY 1690:7588 ID that is already
> supported, using this composition:
>=20
> DIAG + ADB + MODEM + MODEM + RMNET
>=20
> The RMNET interface needs DTR set. Without it the data call connects
> and ARP and DHCP towards the module work, but no traffic is forwarded
> to or from the network.
>=20
> The existing QMI_FIXED_INTF(0x05c6, 0x9026, 3) entry belongs to another
> composition using this product ID. It does not match this module, where
> interface 3 is a CDC data interface.
>=20
> [ ... ]
> E:  Ad=3D88(I) Atr=3D03(Int.) MxPS=3D   8 Ivl=3D32ms
> E:  Ad=3D87(I) Atr=3D02(Bulk) MxPS=3D 512 Ivl=3D0ms
> E:  Ad=3D05(O) Atr=3D02(Bulk) MxPS=3D 512 Ivl=3D0ms
>=20
> Signed-off-by: Marek Figielski <marek@vanilla.pl>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218234326.2473=
304-1-marek@vanilla.pl?part=3D1
