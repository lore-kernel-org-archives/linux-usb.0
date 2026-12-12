Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067468;
	b=j/3VFbeBzrw1I7aKomsV5+BsZpZhJbGWXpIKTar9kXYpj3Fhr9ygbfe1m5LBeyedqTqd
	 L2OzZUqHAuY7q1uVTlT67/qmU3E79TeddM/snUHPv9wMDmfn1Uv07r83VlzJ5sVLOKmLW
	 CiJi67QcRFBgolRHoxW4QfXcO9uh87xwRQXFXaYLgdOVRgj9QAD3nBCCcGfX9fZPYARZb
	 /MEIuk/+p6ZP0K/EgIJ4894gXFXynSB1qzvDVGQh3uoGmjhaJaKAI4JgUUmFP4bZhxx18
	 KMaPyPKHegU8jh1d4eZb6hVRVf6sNV094leYd0S2nWvHzU5gDUp5UHTI7p9tzz0sGjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067468;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6q6vmhfDPUFzGB7gjdz6vQtz3SEvfi8FjIQ2a9dPN1k=;
	b=fmAoMq2LeEoOywyQrr8RObJPIWT83goSKJV2RNdk2qKUaIhlyRzNq6wv3t9QL4cmU5V+
	 B960aDSsbo8digoJi2LhWSwHtmIOk0Aj1JEs15mfAv3K9l3kfVYDe+tsKTbfrMKWyVJCh
	 IETON3DjqqO84Im2/Y3sW24/7cbiAcvOzS4u+AKHmFFujaDy6+LAwVPi9TNLj9D+QZFFl
	 B1PUpZbWV65oPW9sgj0f5Xa1YSqu+4Y0gFjtdD6pV0KTey9ktSpM15isEj1ifTnLTJoKU
	 pvJVHrSfzjriy4a18Y+7ohtkGW4khQXCOMYXtiINy95NuWym1Vc+bExX2lpcRo3rRwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WzTUnTtf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE9B6606A31D
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 09:24:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WzTUnTtf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 739901F00936;
	Sat, 12 Dec 2026 09:24:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797067468;
	bh=6q6vmhfDPUFzGB7gjdz6vQtz3SEvfi8FjIQ2a9dPN1k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WzTUnTtfkSh5tldWd+/6eJYh1avS3MHVrw+Yi3BY+KtdbQM4tJ6ao58dnJv2cUlnc
	 Hw02cETR/eaGuCLg3F0EfTRHNSvqJc/3SJ2PSLZkxDmiDZlmJyB0x2OkfXUdi+4nQA
	 GDn4qjMQlBNhqfH01tIv/Jkq/9bteZ5xdlGcoTkCm69fm/FVmHKiIZAnbULuZeDIIg
	 mt95BWk9OFUPIn3Ba65WTO6ufVmXNOrPUENXrA6ldpzmPJyevK1J2Nwdi/f+NMK3aE
	 owvSNrIFop2w/0+4fRA5Hc6wm9HwOvTCoCB+8mwvFm7vrtVKjLFBKbSq4ypMPlIR2J
	 SYl1BcKgXy0ag==
Message-ID: <sashiko-outbox-265273@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: typec: ucsi: Use the Swap to DFP/UFP bits for
 the data role capability
Reply-To: sashiko-reviews@lists.linux.dev
To: pip-izony <eeodqql09@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261212091424.300357-2-eeodqql09@gmail.com>
References: <20261212091424.300357-2-eeodqql09@gmail.com>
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
Date: Sat, 12 Dec 2026 09:24:28 +0000

> From: Seungjin Bae <eeodqql09@gmail.com>
>=20
> ucsi_register_port() derives the data role capability of a connector only
> from the Operation Mode field of GET_CONNECTOR_CAPABILITY. It reports
> TYPEC_PORT_DRD only when the DRP bit is set, and reports TYPEC_PORT_DFP or
> TYPEC_PORT_UFP for an Rp only or Rd only connector.
>=20
> However, the data role swap capability does not depend on the DRP mode.
> UCSI 3.2 Table 6-17 says the Swap to DFP and Swap to UFP bits are "valid
> only when the operation mode is DRP or Rp only or Rd only", while the Swap
> to SRC and Swap to SNK bits are "valid only when the operation mode is
> DRP". USB PD 3.1 Version 1.7 Section 6.3.9 also says that "DFPs and UFPs
> May have the capability to perform a Data Role Swap", and that the Rp/Rd
> resistors do not change during the swap.
>=20
> As a result, an Rp only connector that reports Swap to UFP, or an Rd only
> connector that reports Swap to DFP, is registered with a fixed data role.
> data_role_store() in the typec class then returns -EOPNOTSUPP before
> calling ucsi_dr_swap(), because cap->data is not TYPEC_PORT_DRD.
>=20
> Report TYPEC_PORT_DRD for an Rp only connector that reports Swap to UFP,
> and for an Rd only connector that reports Swap to DFP. These bits are only
> defined since UCSI 1.1, so check the UCSI version before reading them.
> The power role capability is not changed.
>=20
> Fixes: ceeb162500c3 ("usb: typec: Separate the definitions for data and p=
ower roles")
> Assisted-by: LLM
> Signed-off-by: Seungjin Bae <eeodqql09@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212091424.3003=
57-2-eeodqql09@gmail.com?part=3D1
