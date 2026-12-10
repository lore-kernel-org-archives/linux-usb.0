Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888426;
	b=dc2dJ61Q2btF+TbQS/a9D5atxE3Slqx6QQRQ//NsFf1/pkrk6Cqdyq6I+VRfTN59Rhhx
	 d68m9EZi8+K6ru6Ck7i1ejxNatGBxviRMz0WurRm1sbYu/R9YqFGgk76BtUwMlIHf9jqT
	 mFoXDhjXXWUKGwqohDRoayjVyJIOVJBgHQucWgCa/++vdHzf0HRN9NHY9bAl9tv9lpign
	 xt2XNClylhsMNUsizudVScwxX7FEigE+kVPKFjkO90GtBPbOCxttSKq8PtTgxN4aMahMd
	 EUJ8mIyf7c2a25pG7ecHGRHRhrDmhJdP6c6oCSePZqKMB3LXPscJyo4ejDs+lbU1v5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888426;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tLSynsZ3AziG2QE1ePXtTDUdPp6Csb5MNRIHcfWIjdQ=;
	b=DxF7gFcGUcNJ05pPs7JUMClWyJvFH8lYtIT3QOc6jRcpTBvjqB4B7OKiJCpvqY8n9i1c
	 Jov/Y92mM6yXL8JZuXkNr/FfCFnSHK8gKQXPyw2yoQfHH0u5Zycp3UZ0TDWdTryk1Hsdk
	 L1XOlo8JXO9biLyB2GHCUD6hI9K+4X15QnjohTyR03IZFUpKH4+q/5ml1/V0O1Hvs5jw0
	 9+61FPvhQxUelEj5zkDy1v9g97GnD9U1WB0BNp/jKdN6mR0qyfE8LUaOIVNOUrrD/GfTy
	 3U2tXHzB9528d6GMzK/QDlBjPudGpZZVomxpnWfLAvR55Pvo9uOOpYLl0iw9fZwi5Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pz5oiQDO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F123606A31A
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 07:40:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pz5oiQDO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6CC41F0092B;
	Thu, 10 Dec 2026 07:40:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796888425;
	bh=tLSynsZ3AziG2QE1ePXtTDUdPp6Csb5MNRIHcfWIjdQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Pz5oiQDOhRf2h2h1xkX4VPllBocOBaAjyuEQyD9bbkcrhoewD7R4gBp3Q16z1zjYt
	 n3eZYKgiLrRLfPzga4Omsaqy67nDoGkPhTGcIcMU3LgBgNeAnAVEWgUtvz1FIWwshF
	 t6eV3i0l0hpTXjkWWxLOOt7UANDhYzvfF4wyhKt9lB3uoDpAFCi46K4YxstL5d1Bte
	 iwZ2wF0qmkQvIz4lEmVSE5ZJkgxoXXU3VxfAibSCTg1Bto4lflPcjOMojQNY7rVJQJ
	 +IwsBkk7MSDiZtYtVwFXqyn5BML9ZVlITY/HXsurt4wULY2sxLH2pIlh+lLtNJ3J60
	 6d0iVFTVubaIw==
Message-ID: <sashiko-outbox-260426@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: typec: ucsi: psy: Fix RDO decoding according to
 the selected PDO
Reply-To: sashiko-reviews@lists.linux.dev
To: pip-izony <eeodqql09@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261210071905.216986-3-eeodqql09@gmail.com>
References: <20261210071905.216986-3-eeodqql09@gmail.com>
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
Date: Thu, 10 Dec 2026 07:40:25 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] usb: typec: ucsi: psy: decodes Source-role RDO with partner
  PDOs
- [Medium] usb: typec: ucsi: psy: 3-bit rdo_index() aliases PD 3.1 EPR
  positions
- [Low] usb: typec: ucsi: psy: double unlocked read of con->rdo in psy
  getters
--

commit bd4f2348e81c299336b25b5a1410bc428e70c2b7
Author: Seungjin Bae <eeodqql09@gmail.com>

usb: typec: ucsi: psy: Fix RDO decoding according to the selected PDO

This commit bounds-checks the RDO object position against con->num_pdos
and decodes voltage_now and current_now according to the type of the
selected PDO, adding PPS RDO support and returning 0 for Battery RDO
current_now.

> diff --git a/drivers/usb/typec/ucsi/psy.c b/drivers/usb/typec/ucsi/psy.c
> index 8eb1ed42fbbd9..fd36f5465c786 100644
> --- a/drivers/usb/typec/ucsi/psy.c
> +++ b/drivers/usb/typec/ucsi/psy.c
> @@ -149,11 +149,31 @@ static int ucsi_psy_get_voltage_now(struct ucsi_con=
nector *con,
>  	switch (UCSI_CONSTAT(con, PWR_OPMODE)) {
>  	case UCSI_CONSTAT_PWR_OPMODE_PD:
>  		index =3D rdo_index(con->rdo);
> -		if (index > 0) {
> -			pdo =3D con->src_pdos[index - 1];
> +		if (!index || index > con->num_pdos) {
> +			val->intval =3D 0;
> +			break;
> +		}

[Severity: Medium]
Does rdo_index() truncate USB PD 3.1 EPR object positions here?

In USB PD 3.1, the RDO Object Position field spans 4 bits (B31..28), with
EPR PDOs at positions 8..13.  However, RDO_OBJ_POS_MASK in
include/linux/usb/pd.h is only 0x7, so rdo_index() wraps EPR positions
9..13 into 1..5 and bypasses the new index > con->num_pdos check.

When a UCSI 2.0+ PPM negotiates an EPR contract at positions 9..13,
voltage_now indexes an unrelated SPR PDO in con->src_pdos[], and
ucsi_psy_get_current_now() now regresses for EPR Fixed contracts by
reporting 0 or misdecoded PPS current when the aliased SPR slot is
non-Fixed.  Widening RDO_OBJ_POS_MASK to 0xf is backwards-compatible with
PD 2.0/3.0 (where bit 31 is 0) and lets index > con->num_pdos catch EPR
positions.

> +
> +		pdo =3D con->src_pdos[index - 1];
> +		switch (pdo_type(pdo)) {
> +		case PDO_TYPE_FIXED:
>  			val->intval =3D pdo_fixed_voltage(pdo) * 1000;
> -		} else {
> +			break;
> +		case PDO_TYPE_VAR:
> +		case PDO_TYPE_BATT:
> +			val->intval =3D pdo_min_voltage(pdo) * 1000;
> +			break;
> +		case PDO_TYPE_APDO:
> +			if (pdo_apdo_type(pdo) =3D=3D APDO_TYPE_PPS) {
> +				val->intval =3D ((con->rdo >> RDO_PROG_VOLT_SHIFT) &
> +						RDO_PROG_VOLT_MASK) *
> +						RDO_PROG_VOLT_MV_STEP * 1000;
> +				break;
> +			}

[Severity: Low]
Can con->rdo change between the two unlocked reads in
ucsi_psy_get_voltage_now() and ucsi_psy_get_current_now()?

ucsi_psy_get_prop() runs without con->lock while ucsi_pwr_opmode_change()
updates con->rdo under con->lock:

CPU0                              CPU1
ucsi_psy_get_voltage_now()
  index =3D rdo_index(con->rdo)
  pdo =3D con->src_pdos[index - 1]
                                  ucsi_pwr_opmode_change()
                                    con->rdo =3D UCSI_CONSTAT(con, RDO)
  (con->rdo >> RDO_PROG_VOLT_SHIFT)  <-- decodes new RDO as old type

During a contract transition between different PDO types (such as PPS to
Fixed), the second load in either getter can decode the new RDO using the
bitfield layout of the previous PDO type.  Snapshotting con->rdo once with
READ_ONCE() avoids the mismatch.

[ ... ]

> @@ -219,7 +242,30 @@ static int ucsi_psy_get_current_now(struct ucsi_conn=
ector *con,
> =20
>  	switch (UCSI_CONSTAT(con, PWR_OPMODE)) {
>  	case UCSI_CONSTAT_PWR_OPMODE_PD:
> -		val->intval =3D rdo_op_current(con->rdo) * 1000;
> +		index =3D rdo_index(con->rdo);
> +		if (!index || index > con->num_pdos) {
> +			val->intval =3D rdo_op_current(con->rdo) * 1000;
> +			break;
> +		}
> +
> +		pdo =3D con->src_pdos[index - 1];
> +		switch (pdo_type(pdo)) {

[Severity: Medium]
Should con->src_pdos[] only be indexed when
UCSI_CONSTAT(con, PWR_DIR) =3D=3D TYPEC_SINK?

ucsi_get_src_pdos() always stores the partner's Source PDOs
(is_partner =3D 1):

drivers/usb/typec/ucsi/ucsi.c:ucsi_get_src_pdos() {
...
	ret =3D ucsi_get_pdos(con, TYPEC_SOURCE, 1, con->src_pdos);
...
}

When the local port acts as TYPEC_SOURCE supplying a DRP partner, con->rdo
selects one of the local port's Source PDOs rather than con->src_pdos[].
This introduces a regression in ucsi_psy_get_current_now(): a local Fixed
contract now reports 0 or misdecoded PPS current if the partner's Source
PDO at that index is non-Fixed.  ucsi_psy_get_voltage_now() also decodes a
local-source Fixed RDO as a PPS voltage when the partner's slot is
APDO_TYPE_PPS.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210071905.2169=
86-3-eeodqql09@gmail.com?part=3D1
