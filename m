Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890992;
	b=FiknhpBVQoyRGGIpOMndRpDagFgYt8/u60KyNVqvRk45HdGaROlhQC3clyL1bbRc1p37
	 Tb+ctO/Q0NhQcUUvHFBAcRxX4pHvumx9PWIpm3cJ0yBXmMyuedZ1SCB0oyuLIH3YgwYc0
	 BoygR5cbjk9/I8YfEa0B/oyfLLf6IAxupI8a9a/VmrWP9P2yCXTm0Y9YdQiDckVEYlNTp
	 f1xGQOa/OkrDk9chPPB6nJhZjlb0AcK7XjyFqm9L5cm8zBXoCXAKAYnCa6p1o0grHKko7
	 zfy8TYCE8+WH6Q9P4Ly9Ab/jXmkw4bsRmPbFBo+QB1JEjviVOY2NMh+5KCwdveVV4HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890992;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OCuxk6TpDlUEtdlCqNknohreMEd9BhSxXFMeyDzXIcs=;
	b=L5uLSfFke6R2yARLaamvWJ1TG4voCy9wNrfGb8Mecs+R0e9/Qeou00ivR/LFXaNoq72B
	 gVCD3mBJuisvylfw1zGMpAxQZpCqOevBItnfDWe5598uS1jik3sLKGip/MxqKlgeipMYs
	 ZRuda8T3gh5eSteObXFcJCCF62WyGAINfIskUXFK+w10eOhwnUkIzpCAJqdhCqIc3T/xt
	 lYtSkX3QVw8ZFYBFqAxQguHCeVQEC9c8XGfX+FAsrPbwk99RzrVbVd6hGF3bkV9Pkx3W5
	 PFY1qV6F0jBDV7A9LErYiH1nab4KArsitnEie21Zfy1Rk6jeNH+FOLDiNCV85TZYG8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MVDlfXjK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3877F606A32D
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 08:23:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MVDlfXjK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF2F91F00A13;
	Thu, 10 Dec 2026 08:23:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796890991;
	bh=OCuxk6TpDlUEtdlCqNknohreMEd9BhSxXFMeyDzXIcs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MVDlfXjKTChFPPBi018NqnjWyuO3ZWm4KYA+xUeCvfdlgb5Kr/hcgRse4KUneKNsT
	 zRMAYVPOaURbJKe3zHfWzbK00f4RrePa+PrAfjPF3+Si7VYhy/Iemihp9XmSzMIXip
	 HhA1F9hieyorDVWaIOu3jI9IdBzXkNlPsq7nprFlewVflz/omg0k2Q3UeTMCHzZZXn
	 X4VOgzzXIbwJj94qV2dBrewIZPqLIAOZYUBXJW8Hn+egQ2G7NQUtenSvskwyWHWfKT
	 MN/g8yxCl2UUumM0X3HSAXGyWnX1Lbvzu9CiSa2NVpo4ci1hBRoMC4A20nFPCFPfRv
	 9i4WGelNJzrUQ==
Message-ID: <sashiko-outbox-260517@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: typec: ucsi: Use the Swap to DFP/UFP bits for the
 data role capability
Reply-To: sashiko-reviews@lists.linux.dev
To: pip-izony <eeodqql09@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261210080721.219855-3-eeodqql09@gmail.com>
References: <20261210080721.219855-3-eeodqql09@gmail.com>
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
Date: Thu, 10 Dec 2026 08:23:11 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] usb: typec: ucsi: undefined SWAP_TO_UFP/DFP macros break build
- [Medium] usb: typec: ucsi: missing v1.1 check in ucsi_register_port()
- [Low] usb: typec: ucsi: Fixes trailer cites wrong commit 335e3eff220b
--

commit 1b24515edf08d4365014689ff05ab3d6111bf96f
Author: Seungjin Bae <eeodqql09@gmail.com>

> usb: typec: ucsi: Use the Swap to DFP/UFP bits for the data role capabili=
ty
>
> ucsi_register_port() derives the data role capability of a connector only
> from the Operation Mode field of GET_CONNECTOR_CAPABILITY. It reports
> TYPEC_PORT_DRD only when the DRP bit is set, and reports TYPEC_PORT_DFP or
> TYPEC_PORT_UFP for an Rp only or Rd only connector.
>
> However, the data role swap capability does not depend on the DRP mode.
> UCSI 3.2 Table 6-17 says the Swap to DFP and Swap to UFP bits are "valid
> only when the operation mode is DRP or Rp only or Rd only", while the Swap
> to SRC and Swap to SNK bits are "valid only when the operation mode is
> DRP". USB PD 3.1 Version 1.7 Section 6.3.9 also says that "DFPs and UFPs
> May have the capability to perform a Data Role Swap", and that the Rp/Rd
> resistors do not change during the swap.
>
> As a result, an Rp only connector that reports Swap to UFP, or an Rd only
> connector that reports Swap to DFP, is registered with a fixed data role.
> data_role_store() in the typec class then returns -EOPNOTSUPP before
> calling ucsi_dr_swap(), because cap->data is not TYPEC_PORT_DRD.
>
> Report TYPEC_PORT_DRD for an Rp only connector that reports Swap to UFP,
> and for an Rd only connector that reports Swap to DFP. The power role
> capability is not changed.
>
> Fixes: 335e3eff220b ("usb: typec: ucsi: Update connector cap and status")
> Assisted-by: LLM
> Signed-off-by: Seungjin Bae <eeodqql09@gmail.com>

[Severity: Low]
Commit 335e3eff220b ("usb: typec: ucsi: Update connector cap and status")
only touched ucsi.h.  Should the Fixes tag instead cite ceeb162500c3
("usb: typec: Separate the definitions for data and power roles"), which
introduced the cap->data logic in ucsi_register_port()?

> diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
> index 78c3d81055229..f6a0e50cffa91 100644
> --- a/drivers/usb/typec/ucsi/ucsi.c
> +++ b/drivers/usb/typec/ucsi/ucsi.c
> @@ -1872,9 +1872,11 @@ static int ucsi_register_port(struct ucsi *ucsi, s=
truct ucsi_connector *con)
>  	if (UCSI_CONCAP(con, OPMODE_DRP))
>  		cap->data =3D TYPEC_PORT_DRD;
>  	else if (UCSI_CONCAP(con, OPMODE_DFP))
> -		cap->data =3D TYPEC_PORT_DFP;
> +		cap->data =3D UCSI_CONCAP(con, SWAP_TO_UFP) ?
> +			    TYPEC_PORT_DRD : TYPEC_PORT_DFP;
>  	else if (UCSI_CONCAP(con, OPMODE_UFP))
> -		cap->data =3D TYPEC_PORT_UFP;
> +		cap->data =3D UCSI_CONCAP(con, SWAP_TO_DFP) ?
> +			    TYPEC_PORT_DRD : TYPEC_PORT_UFP;

[Severity: High]
Does this fail to build with CONFIG_TYPEC_UCSI enabled?

UCSI_CONCAP() token-pastes UCSI_CONCAP_ with the field name, so these
expand to UCSI_CONCAP_SWAP_TO_UFP and UCSI_CONCAP_SWAP_TO_DFP, which do
not exist.  In drivers/usb/typec/ucsi/ucsi.h the bitfield macros are named
UCSI_CONCAP_SWAP_TO_UFP_V1_1 and UCSI_CONCAP_SWAP_TO_DFP_V1_1.

[Severity: Medium]
Even with the _V1_1 macro names, can reading these fields trigger a WARN()
on UCSI v1.0 controllers?

Both swap bits use UCSI_DECLARE_BITFIELD_V1_1(), so ucsi_bitfield_read()
warns whenever ucsi->version < UCSI_VERSION_1_1 (as in ucsi_huawei_gaokun)
for a non-DRP Rp-only or Rd-only connector.  Checking ucsi->version >=3D
UCSI_VERSION_1_1 before calling UCSI_CONCAP() avoids the warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210080721.2198=
55-3-eeodqql09@gmail.com?part=3D1
