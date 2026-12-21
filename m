Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882589;
	b=UFR+B0CgWhtEgW1j5GyDYk7Gs1hDUHxFs2guHPe6CCqtA2ThHhrjlNi6pdQ7eg5kyHMN
	 gzCWyUwlLE/dq1ooi911ev+eRmZ8FEdM0pmYp7fdrligWfaj0YZG7lMzyL9yyjxdci1Cy
	 /thjg7MaLJGldh4+u/QMlFfiOwXJUKSa75CPlV7tp6IUKAsouVSd3QgKpFiVBVD9j++1/
	 7NiH0guPYyMJGC85fF2BuIKMwghkQSbKcKcGZtDLyqc62qRlJk4aE+GB6CrdMaH0BKFsl
	 r3DHrVc9htcA6scTypk3oEgEvVdRbkG/RqXe0qXE1PpXPs3KYICbQdRWfbRDlAAgXkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882589;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=38nfr1JFin6hF42lgoHcaIhEwj0TcmuhHYvyAGr8AVk=;
	b=IDQBLvnEyoMvc3G84D4tFZ/jNFcexoJIq3ZOtPjRaMTh86m0iNpIJQHTLslYZuFti6h7
	 LJSzMHcAK6E1T1Vw8NtpJVeeNcORPGrCMGimQkrMrD67ymu4aXZXHfJCOKb7Ht/kd2ESU
	 4RJsiLkM6Gn5SN8zOAYm8sx71aAqn3HM9kyHZjpLDhDHjOSxrVksfIVrI6D7SUTmioAW7
	 HG6w6I7ibzjGFOGwNu4itedqtF10CSa2HDmgqstcvyf+v68/mlUbdYEz7y6Ndwps6u/He
	 8neC8NCTJM1uhDw3J9szsKbSBgI9i/4NWZKkRsDrBI1SCbwh8n9Ie6x7hx2GeKwn/Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DcLqgZ5M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53675606A330
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 19:49:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DcLqgZ5M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E92151F000D9;
	Mon, 21 Dec 2026 19:49:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797882589;
	bh=38nfr1JFin6hF42lgoHcaIhEwj0TcmuhHYvyAGr8AVk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DcLqgZ5Mcc4DZy9QfQZBRmBDpnneBs7LPm5jaTOVXEtAWeNl+QBrIpK5dC06K2HCd
	 4giuPtK+N+vJPRHMQbltVq7yv1KduaGahxcDHxug2l3dzv4q+/jsdOoBiA7cFGSJOz
	 Ksny0X+8AD69luoMN7Oq5nIkD40tb+HMdmfczQlLecn5U99qxmj+VF2Ui6JsZ5LeKQ
	 5p6GHUxzkmWCm84YJ79ia8kgGuWFqcOiZBw39z3ScgFKsY4KQL/EnUXe8SZ3uCRpDu
	 w8Tx36x+nJ8QnBJwbPqbhR5BH0JixXIcMVmPmhvYMkQTzuvbRP/kjsfvv4IvsRmdOI
	 0FRVyNxgb04Xg==
Message-ID: <sashiko-outbox-283034@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3] usb: typec: mux: ps883x: disable USB4 on
 incomplete USB4 platforms
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261221171316.1184659-1046-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-1046-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 19:49:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: typec: ps883x: backport misses DP STATE_F and delay
  prerequisites
--

commit 35247a8d3b18e4e08f58859dadb8f21f2467c815
Author: Jens Glathe <jens.glathe@oldschoolsolutions.biz>

usb: typec: mux: ps883x: disable USB4 on incomplete USB4 platforms

This commit rejects TYPEC_MODE_USB4 with -EOPNOTSUPP in ps883x_set() on
Qualcomm Snapdragon X platforms matching a machine-compatible table so
the Type-C stack falls back to USB3 and DisplayPort Alt Mode.

Link: https://patch.msgid.link/20260922-ps883x-disable-usb4-v5-3-02c0414978=
e6@oldschoolsolutions.biz

> diff --git a/drivers/usb/typec/mux/ps883x.c b/drivers/usb/typec/mux/ps883=
x.c
> index 64e0a61b776a1..c340a632826a8 100644
> --- a/drivers/usb/typec/mux/ps883x.c
> +++ b/drivers/usb/typec/mux/ps883x.c

[ ... ]

> @@ -249,6 +279,9 @@ static int ps883x_set(struct ps883x_retimer *retimer,=
 struct typec_retimer_state
>  			cfg0 |=3D CONN_STATUS_0_USB_3_1_CONNECTED;
>  			break;
>  		case TYPEC_MODE_USB4:
> +			if (retimer->disable_usb4)
> +				return -EOPNOTSUPP;
> +
>  			eudo_data =3D state->data;
> =20
>  			cfg2 |=3D CONN_STATUS_2_USB4_CONNECTED;

[Severity: Medium]
Does this backport also need 42411ff1a7bb ("usb: typec: mux: ps883x:
support TYPEC_DP_STATE_F") and d9eadbba6663 ("usb: typec: mux: ps883x:
add a delay after writing config regs") from the same upstream series?

When a USB4 dock such as the Lenovo 40B0 falls back to DisplayPort Alt
Mode Pin Assignment F, pmic_glink_altmode_enable_dp() passes
TYPEC_DP_STATE_F to ps883x_set().  Without 42411ff1a7bb, it falls into
the default Mode E branch instead of setting USB3 and pin C/D bits.

The downstream QMP combo PHY still enters QMPPHY_MODE_USB3DP in
qmp_combo_typec_mux_set(), creating a lane-routing mismatch that breaks
external display and USB3 on the fallback path.

Without d9eadbba6663, ps883x_configure() also lacks the post-write
settle delay needed for reliable DisplayPort Alt Mode hotplug
transitions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-1046-sashal@kernel.org?part=3D1
