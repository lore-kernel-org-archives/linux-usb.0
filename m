Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397266;
	b=eSu7laPu0iEhEPoq4G3nlstKMxsVbMjepiOu0GbFLqWiTL4XgOv+L18C9dVsRYpDPKgI
	 HTHUAGF+rUaTjxszsZPl5i2eKnubOHcm3sVpF1n5AOI/es17vRu3/X6A9HSSAcRM4x2uU
	 7fbFFHipH8CS5DKbRqgo4Bt0v5Q7tlmwHRx9cOMF8zqaf+lCYl9OfUpqaKBAMmSaKQVQK
	 j6N3/EAckWYxGcSnxnmETaOTxqVhhaiFuHNOWiBoiIJqxI5yt1j1vMupAhH4Ulgn2zvWW
	 FJRh7BMUD48DCcO0ownqVR1vQ0CMnCmvq+rNUno7niTPeTyNEZRf++BG1N4epQ2mLDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397266;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zYOlrKjbKzU4faQJnLTf6y3TBVae+sDkiFAr4G3cnLM=;
	b=FUQ1CzJ+f54tgewu4AZ4HMUNc6/BKXQJrx1QxpWK7F+IAtugggEFyphej1x/xZoAPu7P
	 4s7k1I08jtz8Gaw+7QucwH2xOwgo8eEkT8ndKdhlrjmoI+Lxz1oTQY+Hq23jJkNy7WIUC
	 MeCwQoSdgHjgrfCxk9Do/4Pb46JiKzQL66LfP5+fkNNdBCZblzIqm2+Q7CGKnnjqphOqJ
	 5r0ZctkFAabSe0o92YpY8SFk/LNbLYGFhF4ug5gt5cgL42A4CHil52D/CyiBc03yHfDQa
	 LCFhcTYEW7chAYauC3U0lPkbR9aQHvMx9K1/RDY9FFw5QnM9WYz+/hFslYQipQYmvug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OsWW22xm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08A7E606A31F
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 05:01:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OsWW22xm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DCC31F00936;
	Wed, 16 Dec 2026 05:01:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797397265;
	bh=zYOlrKjbKzU4faQJnLTf6y3TBVae+sDkiFAr4G3cnLM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OsWW22xmvPqPuHSJk8MMqEwDE/CJqFhJyMg9P4E48aNYhjM4Cxv6E2Tl0iNyR+ItJ
	 C1wdfu2j/2HOTd6zJcSZ1vF3RGzSzSnWyBuWFmmnCMY9RKO2Ml+ZqqADkZduFevb78
	 4uKeKA99V4dhjfQTpgMzzh7sWVJYyiJozi5RG5IMVRKnAU2AzQZB7CXjlUwyImsgx7
	 MAw2EsPsHemX3VLNgR6yQtQ3iMKtbjg6NXKx3CRTVuJwZMtT38shmo2ERB5E0xYqwy
	 C6HS7dAMyIPzp/yBKlQW0HRGmovHBpLNiaM3yAWw6X8ifP3M3YR/+ZujyX7/qc/dM1
	 ontfUwpcnYvAQ==
Message-ID: <sashiko-outbox-272123@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] usb: typec: ucsi: Fix deadlock between port
 unregistration and DP altmode work
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?Q2hpYS1MaW4gS2FvIChBY2VMYW4p?= <acelan@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261216045006.2076332-1-acelan@gmail.com>
References: <20261216045006.2076332-1-acelan@gmail.com>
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
Date: Wed, 16 Dec 2026 05:01:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] usb: typec: ucsi: macro argument split breaks build in
  test_bit/clear_bit
--

commit 4029a4152a3d5f07e5bfccc5acf9bbb7514c8798
Author: Chia-Lin Kao (AceLan) <acelan.kao@canonical.com>

usb: typec: ucsi: Fix deadlock between port unregistration and DP altmode w=
ork

This commit clears the cached UCSI_CONSTAT_CONNECTED bit in
ucsi_unregister_port() before unregistering the partner and switches
ucsi_con_mutex_lock() to read that bit with test_bit().

> diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
> index 9d28d9d9d5c6c..863cd6f0fccdd 100644
> --- a/drivers/usb/typec/ucsi/ucsi.c
> +++ b/drivers/usb/typec/ucsi/ucsi.c
> @@ -2024,6 +2024,7 @@ static void ucsi_unregister_port(struct ucsi_connec=
tor *con)
> =20
>  	if (con->wq) {
>  		mutex_lock(&con->lock);
> +		clear_bit(UCSI_CONSTAT_CONNECTED.offset, con->status);
>  		ucsi_unregister_partner(con);

[ ... ]

> @@ -2351,7 +2352,7 @@ bool ucsi_con_mutex_lock(struct ucsi_connector *con)
> =20
>  	while (connected && !mutex_locked) {
>  		mutex_locked =3D mutex_trylock(&con->lock) !=3D 0;
> -		connected =3D UCSI_CONSTAT(con, CONNECTED);
> +		connected =3D test_bit(UCSI_CONSTAT_CONNECTED.offset, con->status);

[Severity: High]
Does passing UCSI_CONSTAT_CONNECTED.offset directly to test_bit() and
clear_bit() break the build?

UCSI_DECLARE_BITFIELD() expands to an unparenthesized compound literal
containing commas:

drivers/usb/typec/ucsi/ucsi.h:
#define UCSI_DECLARE_BITFIELD(_ver_, _offset_, _size_)			\
(struct ucsi_bitfield) {						\
	.version =3D _ver_,						\
	.offset =3D _offset_,						\
	.size =3D _size_,							\
}

Because test_bit(nr, addr) expands to bitop(_test_bit, nr, addr) and
curly braces do not shield commas from macro argument parsing, the
preprocessor splits nr into multiple arguments and fails to compile on
all architectures.

The clear_bit() call hits the same argument split on architectures where
clear_bit() forwards to another macro, such as 32-bit arm and m68k.
Wrapping the UCSI_DECLARE_BITFIELD() expansion in parentheses in
drivers/usb/typec/ucsi/ucsi.h would fix both sites.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216045006.2076=
332-1-acelan@gmail.com?part=3D1
