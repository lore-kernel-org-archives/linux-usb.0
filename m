Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882510;
	b=WASp/U19d9PBLoFo3gZItNZ8cdFBx+Uv4OoAJvSffRuPVjhZyf+3ipiDXDf9OXtL3MWB
	 pW3sXGwxgtGgBjEqEFD55GoXN2hMUHNUalfiwviJqM1HZkMb5z0RxNrv39XXVA0ho7GpY
	 dLDbDu8OLkycKtvM8uN1//LChYnqt5Qi/W4rwyFQsV5x8utO6E8wtc9VecMy8sLyGl4eb
	 vyOE/DylTZShW5Pnxwygb25g5qjr97MVBrEi7l+bCmNvh+2cOLW0gHmIPtqDhufmtv7Cc
	 3yA/l/99eirOlcz8wLHfNzhzq3vOFU232vnBSN29QirrHYXHSqTARbR46JmjV33RUPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882510;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PGfnJ3ZXBNpy5d4MbPXhQ745NWa9ncbixL4S1KwjUxs=;
	b=P9gvP3Zm72iAxVBgDjJhzvRSi6kDvNb2GAu+AZXtxFnjRzsSnvtEorgbtupVsaWvCWwP
	 C7bt8Sv3/WPNN9xhnQ16ho9Kww4GZm8sdeenjJxnRZAQpECVYb4mvS/TRx4XQCqgSTf7A
	 mZdOK4OwQ3fBxzbTnKf0fWrM5R2pPYQQzTGE1oCHLElTTuPlLKT5RK7k3cP7TTEqmANGS
	 ge39L2l7Is9yY7hjd1SeSlWB78Kb9zPVdTY7da6iEOsOub1hbq1Ud8rebPgOdQmTitukP
	 ADR9d5Fc4ohpQVxn3kfrea8tXC/XuuPzS5yabijcU78ivZyy/She2lvHnCRAzNsyUQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y9BS7T+Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DF32606A31A
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 19:48:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y9BS7T+Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD8681F000D9;
	Mon, 21 Dec 2026 19:48:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797882509;
	bh=PGfnJ3ZXBNpy5d4MbPXhQ745NWa9ncbixL4S1KwjUxs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y9BS7T+ZTM/ufApDPBbSjiiIUpxGCU1kldpBhabUN3eQ0TuVNjhv5r179AJp8bopx
	 2wTEKXSJg5FP2OnuF81GAF3HdS8tbVjQmihL9u7jfEMM9vCDYjaXsDoWlRSPYurjmz
	 OrSObYj/PhKGu2ZSwhkG/EReXRLJTvWMagfU0Rk2EG6/zCNa/99LCGeWHEvi9nn48K
	 P77qcMhghDHoqZ5+x/FCaaDxY1i9C8/mKTcwnZhp10reSJLNB8QRDY3XKZS3VU7QLm
	 uMX/e1uHD8n//zF/QigJdUdT+rh7pmVT33CcMQdd0MmzQ86883k+Gti4+ZHtnyJIIg
	 r3Qjv4iOQaH9w==
Message-ID: <sashiko-outbox-283021@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3] net: usb: qmi_wwan: add Compal EXC-T1
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261221171316.1184659-1074-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-1074-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 19:48:29 +0000

> From: Ian Lin <ian.lin@jetone.com.tw>
>=20
> [ Upstream commit 3bfa48d011fbf41b50480a12efa0e26990c43b36 ]
>=20
> The Compal EXC-T1 is a Qualcomm MDM9207-based LTE modem which reports
> "EXC-x1" as its USB product string. It exposes its QMI function on
> interface 5.
>=20
> Add a fixed-interface match for the QMI function.
>=20
> Tested on a Compal EXC-T1 modem using an Ubuntu kernel build. Interface
> 5 bound to qmi_wwan and exposed cdc-wdm2 and wwan1.
>=20
> Signed-off-by: Ian Lin <ian.lin@jetone.com.tw>
> Link: https://patch.msgid.link/20260904075741.55778-1-ian.lin@jetone.com.=
tw
> Signed-off-by: Jakub Kicinski <kuba@kernel.org>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-1074-sashal@kernel.org?part=3D1
